# spectrwm: terminal key, workspaces, screenshot key, quit
desktop() { xprop -root _NET_CURRENT_DESKTOP | sed 's/.*= //'; }
extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "spectrwm: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "spectrwm: Super+2 goes to workspace II" same "$(desktop)" 1
	key super+1
	if command -v scrot >/dev/null; then
		key Print
		check "spectrwm: Print saves to ~/Downloads" waitfor sh -c 'ls "$HOME"/Downloads/*.png >/dev/null 2>&1'
	fi
	key super+shift+e
	check "spectrwm: Super+Shift+E quits" waitfor ended
}
