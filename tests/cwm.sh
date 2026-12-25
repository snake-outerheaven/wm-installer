extra() {
	command -v xdotool >/dev/null || return
	workspaces super+2 super+1 super+shift+2
	key super+shift+e
	check "cwm: Super+Shift+e ends the session" waitfor ended
}
