#!/bin/sh
# ~/.xinitrc - X session on OpenBSD (startx; xenodm's ~/.xsession reads this file)
# Shared by all window managers: everything that starts with the session lives here,
# and the last line runs the one chosen with `sh install.sh cwm|i3|amiwm`.
# Every optional program is guarded: if it is missing, the session starts anyway.

# amiwm-wallpaper lives in ~/.local/bin
export PATH="$HOME/.local/bin:$PATH"

# session D-Bus bus (dunst and copyq need it)
if [ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ] && command -v dbus-launch >/dev/null; then
	eval "$(dbus-launch --sh-syntax --exit-with-session)"
fi

conf=${XDG_CONFIG_HOME:-$HOME/.config}
wm=$(cat "$conf/wm-installer/wm" 2>/dev/null || cat "$conf/cwm-config/wm" 2>/dev/null)
# cwm (in base) if unset or not installed
case "$wm" in
i3|amiwm) command -v "$wm" >/dev/null || wm=cwm ;;
*) wm=cwm ;;
esac

# X colors (xterm, xclock...)
[ -f "$HOME/.Xresources" ] && xrdb -merge "$HOME/.Xresources"

# wallpaper: the ~/.fehbg that feh writes when you pick one (feh --bg-fill image);
# without it, ~/.wallpaper.png (feh writes ~/.fehbg then); with neither, the one that comes with
# the installer (--no-fehbg: it stays a default, not your choice); without feh, plain gray
# (amiwm has its own window over the root: see ~/.local/bin/amiwm-wallpaper)
if [ "$wm" = amiwm ]; then
	amiwm-wallpaper &
	command -v xbindkeys >/dev/null && xbindkeys	# global keys; it goes to the background
elif command -v feh >/dev/null && [ -f "$HOME/.fehbg" ]; then
	sh "$HOME/.fehbg"
elif command -v feh >/dev/null && [ -f "$HOME/.wallpaper.png" ]; then
	feh --bg-fill "$HOME/.wallpaper.png"
elif command -v feh >/dev/null && [ -f "$HOME/.local/share/wm-installer/wallpaper.png" ]; then
	feh --no-fehbg --bg-fill "$HOME/.local/share/wm-installer/wallpaper.png"
else
	xsetroot -solid "#282828"
fi

# notifications and clipboard
command -v dunst >/dev/null && dunst &
command -v copyq >/dev/null && copyq &

# lock after 5 idle minutes; -no turns off locking from the screen corner
[ -x /usr/local/bin/i3lock ] && xidle -no -timeout 300 -program "/usr/local/bin/i3lock -c 282828" &

exec "$wm"
