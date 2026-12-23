# Lumina: keys of the Fluxbox under it, workspaces and end of session
extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "lumina: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "lumina: Super+2 goes to the second workspace" \
		same "$(xprop -root _NET_CURRENT_DESKTOP | awk '{ print $NF }')" 1
	key super+shift+e
	check "lumina: Super+Shift+e ends the session" waitfor ended
}
