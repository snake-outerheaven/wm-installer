# ctwm: config check, keys and workspaces
ctwm_on_probe() {	# window keys act on the window under the pointer
	xdotool mousemove --window "$(xwininfo -name probe | awk '/Window id/ { print $4 }')" 30 30; sleep 1
}
ctwm_gone() { ! visible probe; }
# a bad keyword makes ctwm skip the rest of its block (it left the window list white)
ctwm_config() { ctwm --cfgchk -f "$HOME/.ctwmrc" 2>&1 | grep -q 'No errors found'; }
extra() {
	check "ctwm: the config has no errors" ctwm_config
	check "ctwm: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || return
	key super+Return
	check "ctwm: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "ctwm: Super+2 leaves the window behind" waitfor ctwm_gone
	key super+1
	check "ctwm: Super+1 brings it back" waitfor visible probe
	ctwm_on_probe; key super+shift+3
	check "ctwm: Super+Shift+3 sends the window away" waitfor ctwm_gone
	key super+3
	check "ctwm: and it is on the third workspace" waitfor visible probe
	key super+1
	check "ctwm: and only there" waitfor ctwm_gone
	key super+3; ctwm_on_probe; key super+shift+q
	check "ctwm: Super+Shift+q closes the window" waitfor ctwm_gone
	key super+shift+e
	check "ctwm: Super+Shift+e ends the session" waitfor ended
}
