# emwm: frame, keys and menu (never run: emwm was not available when this was written)
extra() {
	check "emwm: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || { echo "skip  emwm keys and menu (no xdotool)"; return; }
	sleep 2
	key super+Return
	check "emwm: Super+Enter starts the terminal" waitfor terminal
	# hold the right button on the background, release on the last item, confirm
	xdotool mousemove 800 300 mousedown 3; sleep 1
	xdotool mousemove 850 479; sleep 1; xdotool mouseup 3; sleep 1
	key Return
	check "emwm: menu > End session ends it" waitfor ended
}
