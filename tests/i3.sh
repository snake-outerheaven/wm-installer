extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "i3: Super+Enter starts the terminal" waitfor terminal
}
