# icewm: keys, menu and workspaces
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
extra() {
	command -v xdotool >/dev/null || { echo "skip  icewm keys (no xdotool)"; return; }
	key super+Return
	check "icewm: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"; key super+d; key Return
	check "icewm: the first Start menu item starts the terminal" waitfor terminal
	if command -v xprop >/dev/null; then
		key super+2
		check "icewm: Super+2 goes to the second workspace" waitfor desk 1
		key super+1
	fi
	key super+shift+e; key alt+o
	check "icewm: Super+Shift+E and OK end the session" waitfor ended
}
