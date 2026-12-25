extra() {
	command -v xdotool >/dev/null || return
	workspaces super+2 super+1 super+shift+2
}
