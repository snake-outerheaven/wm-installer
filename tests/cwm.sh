extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "cwm: Super+Enter starts the terminal" waitfor terminal
}
