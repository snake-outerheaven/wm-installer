# E16: keys from xbindkeys, desktops and logout through eesh
extra() {
	command -v xdotool >/dev/null && command -v xbindkeys >/dev/null || return
	key super+Return
	check "enlightenment: Super+Enter starts the terminal" waitfor terminal
	sleep 3	# the start file sets the desktops after 3 s
	key super+2
	check "enlightenment: Super+2 goes to the second desktop" \
		same "$(xprop -root _NET_CURRENT_DESKTOP | awk '{ print $NF }')" 1
	key super+shift+e
	sleep 2
	xdotool key Return	# in case E16 asks to confirm
	check "enlightenment: Super+Shift+e ends the session" waitfor ended
}
