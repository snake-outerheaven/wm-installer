# pekwm: keys, menu and workspaces
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
extra() {
	command -v xdotool >/dev/null || { echo "skip  pekwm keys (no xdotool)"; return; }
	key super+Return
	check "pekwm: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"; xdotool mousemove 640 200; key super+d; key Return
	check "pekwm: the first menu item starts the terminal" waitfor terminal
	if command -v xprop >/dev/null; then
		key super+2
		check "pekwm: Super+2 goes to the second workspace" waitfor desk 1
		key super+1
	fi
	xdotool mousemove 640 200; key super+d; key Up; key Return
	check "pekwm: Quit in the menu ends the session" waitfor ended
}
