# kde: colors, wallpaper, the custom keys, desktops and ending the session
# (messages of Plasma itself on a test screen without a system bus)
# shellcheck disable=SC2034 # read by test-session.sh
ignore='system bus|system D-Bus|org\.freedesktop|nm_applet|nm-applet|polkit-mate|GPU class|tiles configuration|No such slot|kdeinit5'
desktop() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
shot_saved() { ls "$HOME"/Downloads/*.png >/dev/null 2>&1; }
shown() { xdotool search --onlyvisible --class "$1" >/dev/null 2>&1; }
# pressed again: on a busy machine the custom commands are registered late
press_terminal() { key super+Return; terminal; }
extra() {
	check "kde: kwin frames the window" waitfor framed probe
	check "kde: the wallpaper is set" waitfor test -f "$HOME/.config/wm-installer/kde-wallpaper-set"
	command -v xdotool >/dev/null || { echo "skip  kde keys (no xdotool)"; return; }
	sleep 3
	check "kde: Super+Enter starts the terminal" waitfor press_terminal
	key super+3
	check "kde: Super+3 goes to desktop 3" waitfor desktop 2
	key super+1
	check "kde: Super+1 goes back" waitfor desktop 0
	if command -v scrot >/dev/null; then
		key Print
		check "kde: Print saves a screenshot in Downloads" waitfor shot_saved
	fi
	key super+d
	check "kde: Super+D opens KRunner" waitfor shown krunner
	key Escape; sleep 1
	if [ -n "${SHOTS:-}" ]; then
		mkdir -p "$SHOTS"; sleep 2; import -window root "$SHOTS/kde-desktop.png"
	fi
	key super+shift+e; sleep 4
	if [ -n "${SHOTS:-}" ]; then import -window root "$SHOTS/kde-leave.png"; fi
	key Return
	check "kde: Super+Shift+E ends the session" waitfor ended
}
