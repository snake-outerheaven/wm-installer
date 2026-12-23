# sawfish: keys, workspaces and quit
# Debian's site files look for GNOME; OpenBSD has no such files
# shellcheck disable=SC2034 # read by test-session.sh
ignore='No such file or directory, gnome'
current() { sawfish-client -e current-workspace 2>/dev/null; }
extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "sawfish: Super+Enter starts the terminal" waitfor terminal
	a=$(current); key super+2
	check "sawfish: Super+2 changes the workspace" test "$(current)" != "$a"
	check "sawfish: the window stays on the first one" sh -c '! xwininfo -name probe | grep -q IsViewable'
	key super+1
	check "sawfish: Super+1 comes back" waitfor visible probe
	xdotool mousemove --window "$(xdotool search --name '^probe$')" 20 20 click 1; sleep 1
	key super+shift+2; key super+2
	check "sawfish: Super+Shift+2 sends the window" waitfor visible probe
	key super+shift+e
	check "sawfish: Super+Shift+e ends the session" waitfor ended
}
