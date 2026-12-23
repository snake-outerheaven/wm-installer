# wm2: keys from xbindkeys and the dmenu session menu (wm2's own menu cannot be changed)
wm2_pick() {	# $1 = the start of an item of wm2-menu
	key super+d; sleep 1; xdotool type "$1"; sleep 1; key Return
}
extra() {
	check "wm2: the window gets a frame" waitfor framed probe
	if ! command -v xdotool >/dev/null || ! command -v xbindkeys >/dev/null; then
		echo "skip  wm2 keys (no xdotool or xbindkeys)"; return
	fi
	key super+Return
	check "wm2: Super+Enter starts the terminal" waitfor terminal
	if command -v dmenu >/dev/null; then
		: >"$HOME/terminal"; wm2_pick Term
		check "wm2: Super+d > Terminal starts it" waitfor terminal
		wm2_pick End
		check "wm2: Super+d > End session ends it" waitfor ended
	else
		key super+shift+e
		check "wm2: Super+Shift+e ends the session" waitfor ended
	fi
}
