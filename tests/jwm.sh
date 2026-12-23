# jwm: keys, menu and workspaces
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
extra() {
	command -v xdotool >/dev/null || { echo "skip  jwm keys (no xdotool)"; return; }
	key super+Return
	check "jwm: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"; xdotool mousemove 640 100; key super+d; key Return
	check "jwm: the first menu item starts the terminal" waitfor terminal
	if command -v xprop >/dev/null; then
		key super+2
		check "jwm: Super+2 goes to the second workspace" waitfor desk 1
		key super+1
	fi
	key super+shift+e
	check "jwm: Super+Shift+E asks before quitting" waitfor visible Confirm
	key Return
	check "jwm: Enter in the dialog ends the session" waitfor ended
}
