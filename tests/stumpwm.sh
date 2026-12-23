# stumpwm: split, keys, workspaces, the menu and the wallpaper over StumpWM's own
# shellcheck disable=SC2034 # read by test-session.sh
ignore='^;'	# SBCL's compiler notes on the first start
# the first start may compile Lisp for a long time
wm_up() { waitfor framed probe || waitfor framed probe || waitfor framed probe || waitfor framed probe; }
desktop_is() { xprop -root _NET_CURRENT_DESKTOP 2>/dev/null | grep -q "= $1\$"; }
size() { xwininfo -name "$1" 2>/dev/null | sed -n "s/^ *$2: *//p"; }
smaller() { n=$(size "$1" "$2"); [ -n "$n" ] && [ "$n" -lt "$3" ]; }
between() { n=$(size "$1" "$2"); [ -n "$n" ] && [ "$n" -gt "$3" ] && [ "$n" -lt "$4" ]; }
gone() { ! xwininfo -name "$1" >/dev/null 2>&1; }
extra() {
	check "stumpwm: it manages the window" wm_up
	check "stumpwm: the first workspace is split in two columns" waitfor between probe Width 600 660
	check "stumpwm: the wallpaper is painted again after start" waitfor colors
	command -v xdotool >/dev/null || { echo "skip  stumpwm keys and menu (no xdotool)"; return; }
	key super+Right
	xterm -T second -e sleep 160 & PIDS="$! $PIDS"
	check "stumpwm: and the right column in two rows" waitfor smaller second Height 400
	: >"$HOME/terminal"; key super+Return
	check "stumpwm: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "stumpwm: Super+2 goes to workspace 2" waitfor desktop_is 1
	key super+1
	check "stumpwm: Super+1 comes back" waitfor desktop_is 0
	key super+shift+q
	check "stumpwm: Super+Shift+q closes the window" waitfor gone second
	: >"$HOME/terminal"; key super+m; key Return
	check "stumpwm: menu > Terminal starts it" waitfor terminal
	check "stumpwm: still running" running stumpwm
	key super+m; key Up; key Return
	check "stumpwm: menu > End session ends it" waitfor ended
}
