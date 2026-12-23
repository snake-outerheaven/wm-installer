# twm: keys and the root menu
twm_on_probe() {	# twm focus and window keys follow the pointer
	xdotool mousemove --window "$(xwininfo -name probe | awk '/Window id/ { print $4 }')" 30 30; sleep 1
}
twm_menu() {	# $1 = y of the item in the menu opened at 1100,200
	xdotool mousemove 1100 200 mousedown 1; sleep 1
	xdotool mousemove 1100 "$1"; sleep 1; xdotool mouseup 1; sleep 1
}
twm_gone() { ! visible probe; }
extra() {
	check "twm: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || return
	check "twm: the window list is up" waitfor visible "TWM Icon Manager"
	key super+Return
	check "twm: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"; twm_menu 219
	check "twm: root menu > Terminal starts it" waitfor terminal
	twm_on_probe; key super+shift+q
	check "twm: Super+Shift+q closes the window" waitfor twm_gone
	twm_menu 428
	check "twm: root menu > End session ends it" waitfor ended
}
