#!/bin/sh
# ~/.xinitrc - X session on OpenBSD (startx; xenodm's ~/.xsession reads this file)
# Shared by all window managers and desktops. `sh install.sh NAME` writes the choice, and its
# ~/.config/wm-installer/start/NAME.wm (or NAME.de) is read here: it ends in `exec`, or returns
# if the program is not installed, and then cwm (in base) starts.
# Every optional program is guarded: if it is missing, the session starts anyway.

export PATH="$HOME/.local/bin:$PATH"	# amiwm-wallpaper and other scripts of the packages

# session D-Bus bus (dunst and copyq need it)
if [ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ] && command -v dbus-launch >/dev/null; then
	eval "$(dbus-launch --sh-syntax --exit-with-session)"
fi

wm=$(cat "${XDG_CONFIG_HOME:-$HOME/.config}/wm-installer/wm" 2>/dev/null)
start="$HOME/.config/wm-installer/start/${wm:-cwm}"

# X colors (xterm, xclock...)
[ -f "$HOME/.Xresources" ] && xrdb -merge "$HOME/.Xresources"

# wallpaper: the ~/.fehbg that feh writes when you pick one (feh --bg-fill image);
# without it, ~/.wallpaper.png (feh writes ~/.fehbg then); with neither, the one named in the
# "# wallpaper:" line of the start file, or the installer's (--no-fehbg: a default, not your
# choice); without feh, plain gray. A WM that paints the root when it starts calls it again.
wallpaper() {
	share="$HOME/.local/share/wm-installer"
	img="$share/wallpapers/$(sed -n 's/^# wallpaper: *//p' "$start".* 2>/dev/null).png"
	[ -f "$img" ] || img="$share/wallpaper.png"
	if ! command -v feh >/dev/null; then
		xsetroot -solid "#282828"
	elif [ -f "$HOME/.fehbg" ]; then
		sh "$HOME/.fehbg"
	elif [ -f "$HOME/.wallpaper.png" ]; then
		feh --bg-fill "$HOME/.wallpaper.png"
	elif [ -f "$img" ]; then
		feh --no-fehbg --bg-fill "$img"
	fi
}

# a desktop (.de) brings its own wallpaper, notifications, clipboard and lock: it starts here
# shellcheck disable=SC1090 # chosen at run time
[ -r "$start.de" ] && . "$start.de"

wallpaper

# notifications and clipboard
command -v dunst >/dev/null && dunst &
command -v copyq >/dev/null && copyq &

# lock after 5 idle minutes; -no turns off locking from the screen corner
[ -x /usr/local/bin/i3lock ] && xidle -no -timeout 300 -program "/usr/local/bin/i3lock -c 282828" &

# shellcheck disable=SC1090 # chosen at run time
[ -r "$start.wm" ] && . "$start.wm"
exec cwm
