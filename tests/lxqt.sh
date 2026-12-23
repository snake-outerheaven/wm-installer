# lxqt: keys of openbox, desktops, the desktop menu, wallpaper and ending the session
# Linux autostart programs of the test machine, and a test screen without a system bus
# shellcheck disable=SC2034 # read by test-session.sh
ignore='system bus|system D-Bus|nm_applet|nm-applet|polkit-mate'
desktop() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
wallpaper_shown() { [ "$(import -window root -crop 600x400+340+100 "$T/w.png" && identify -format %k "$T/w.png")" -gt 100 ]; }
shot_saved() { ls "$HOME"/Downloads/*.png >/dev/null 2>&1; }
shown() { xdotool search --onlyvisible --class "$1" >/dev/null 2>&1; }
extra() {
	check "lxqt: the panel runs" waitfor pgrep_name lxqt-panel
	check "lxqt: openbox frames the window" waitfor framed probe
	command -v import >/dev/null && check "lxqt: the wallpaper is shown" waitfor wallpaper_shown
	command -v xdotool >/dev/null || { echo "skip  lxqt keys (no xdotool)"; return; }
	key super+Return
	check "lxqt: Super+Enter starts the terminal" waitfor terminal
	key super+3
	check "lxqt: Super+3 goes to desktop 3" waitfor desktop 2
	key super+1
	if command -v scrot >/dev/null; then
		key Print
		check "lxqt: Print saves a screenshot in Downloads" waitfor shot_saved
	fi
	if command -v lxqt-runner >/dev/null; then
		key super+d
		check "lxqt: Super+D opens the launcher" waitfor shown lxqt-runner
		key Escape
	fi
	: >"$HOME/terminal"
	xdotool mousemove 1100 200 click 3; sleep 2
	key Down; key Return
	check "lxqt: desktop menu > Terminal starts it" waitfor terminal
	if [ -n "${SHOTS:-}" ]; then
		mkdir -p "$SHOTS"; xdotool mousemove 1100 200 click 3; sleep 2
		import -window root "$SHOTS/lxqt-menu.png"; key Escape
	fi
	key super+shift+e; sleep 2
	if [ -n "${SHOTS:-}" ]; then import -window root "$SHOTS/lxqt-leave.png"; fi
	key alt+y
	check "lxqt: Super+Shift+E ends the session" waitfor ended
}
# shellcheck disable=SC2009 # the same way as test-session.sh
pgrep_name() { ps -A -o comm= | grep -q "^$1"; }
