# windowlab: the bar menu and the keys
item() {	# $1 = x of the item in the bar menu (hold the right button)
	xdotool mousemove 1100 8 mousedown 3; sleep 1
	xdotool mousemove "$1" 8; sleep 1; xdotool mouseup 3; sleep 1
}
extra() {
	check "windowlab: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || return
	item 38
	check "windowlab: the Terminal menu item starts it" waitfor terminal
	if command -v xbindkeys >/dev/null; then
		: >"$HOME/terminal"; key super+Return
		check "windowlab: Super+Enter starts the terminal" waitfor terminal
	fi
	xdotool mousemove --window "$(xdotool search --name '^probe$')" 20 20 click 1; sleep 1
	xdotool key alt+F11; sleep 1
	check "windowlab: Alt+F11 makes the window full screen" sh -c 'xwininfo -name probe | grep -qE "Width: 12[78]"'
	xdotool key alt+F11; sleep 1
	item 345
	check "windowlab: the End session menu item ends it" waitfor ended
}
