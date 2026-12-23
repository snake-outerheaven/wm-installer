# amiwm: screens, menus, keys and wallpapers (1280x720)
screen_of() {	# the name of the amiwm screen that holds the window $1
	xwininfo -root -tree | awk -v w="\"$1\"" 'match($0, /"Workbench[ IVX]*"/) { s = substr($0, RSTART + 1, RLENGTH - 2) }
	    index($0, w) { print s; exit }'
}
menu() {	# $1 = x of the menu in the bar, $2 = y of the item
	xdotool mousemove 700 8 mousedown 3; sleep 1
	xdotool mousemove "$1" 8; sleep 1
	xdotool mousemove "$1" "$2"; sleep 1; xdotool mouseup 3; sleep 1
}
extra() {
	check "amiwm: the window gets a frame" waitfor framed probe
	check "amiwm: four screens" same "$(xwininfo -root -children | grep -c '"Workbench')" 4
	command -v display >/dev/null && check "amiwm: the wallpaper is on the backdrop" waitfor colors
	command -v xdotool >/dev/null || { echo "skip  amiwm menus and keys (no xdotool)"; return; }
	menu 250 42
	check "amiwm: Tools > Terminal starts it" waitfor terminal
	if command -v xbindkeys >/dev/null; then
		: >"$HOME/terminal"; key super+Return
		check "amiwm: Super+Enter starts the terminal" waitfor terminal
	fi
	xdotool mousemove 1268 8 click 1; sleep 1
	xterm -T second -e sleep 60 & PIDS="$! $PIDS"
	waitfor visible second
	check "amiwm: the bar button changes the screen" same "$(screen_of second)" "Workbench II"
	menu 300 26
	check "amiwm: Screens > New Screen makes one" same "$(xwininfo -root -children | grep -c '"New Screen"')" 1
	check "amiwm: still running" running amiwm
	menu 250 184
	check "amiwm: Tools > End session ends it" waitfor ended
}
