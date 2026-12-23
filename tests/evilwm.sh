# evilwm: keys from evilwm and from xbindkeys, virtual desktops, quit
desk() { xprop -root _NET_CURRENT_DESKTOP | sed 's/.*= //'; }
desk_of() { xprop -id "$(xdotool search --name '^probe$')" _NET_WM_DESKTOP | sed 's/.*= //'; }
extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "evilwm: Super+Enter starts the terminal" waitfor terminal
	if command -v xbindkeys >/dev/null; then
		: >"$HOME/terminal"; key super+e
		check "evilwm: Super+e starts the file manager" waitfor terminal
		xdotool mousemove --window "$(xdotool search --name '^probe$')" 20 20; sleep 1
		key super+shift+2
		check "evilwm: Super+Shift+2 sends the window" same "$(desk_of)" 1
		key super+2
		check "evilwm: Super+2 changes the desktop" same "$(desk)" 1
		key super+shift+e
		check "evilwm: Super+Shift+e ends the session" waitfor ended
	fi
}
