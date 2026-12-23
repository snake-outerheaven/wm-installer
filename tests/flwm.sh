# flwm: keys from xbindkeys and the menu made of ~/.wmx
extra() {
	check "flwm: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || return
	# background menu at 1000,300: the pointer lands on the window list, Terminal is below
	xdotool mousemove 1000 300 mousedown 1; sleep 1
	xdotool mousemove 1004 446; sleep 1; xdotool mouseup 1
	check "flwm: menu > Terminal starts it" waitfor terminal
	command -v xbindkeys >/dev/null || { echo "skip  flwm keys (no xbindkeys)"; return; }
	: >"$HOME/terminal"; key super+Return
	check "flwm: Super+Enter starts the terminal" waitfor terminal
	key super+shift+e
	check "flwm: Super+Shift+e ends the session" waitfor ended
}
