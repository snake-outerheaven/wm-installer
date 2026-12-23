# blackbox: keys (xbindkeys), workspaces and the root menu
desk() { [ "$(xdotool get_desktop 2>/dev/null)" = "$1" ]; }
on_desk() { [ "$(xdotool get_desktop_for_window "$1" 2>/dev/null)" = "$2" ]; }
gone() { ! xwininfo -name "$1" >/dev/null 2>&1; }
extra() {
	command -v xdotool >/dev/null || return
	command -v xbindkeys >/dev/null || { echo "skip  blackbox keys (no xbindkeys)"; return; }
	sleep 2	# the wallpaper is painted again
	key super+Return
	check "blackbox: Super+Enter starts the terminal" waitfor terminal
	win=$(xdotool search --name '^probe$' | head -1)
	xdotool windowactivate "$win"; sleep 1
	key super+shift+3
	check "blackbox: Super+Shift+3 sends the window to workspace 3" waitfor on_desk "$win" 2
	key super+2
	check "blackbox: Super+2 goes to workspace 2" waitfor desk 1
	key super+3
	if command -v wmctrl >/dev/null; then
		xdotool windowactivate "$win"; sleep 1; key super+shift+q
		check "blackbox: Super+Shift+q closes the window" waitfor gone probe
	else
		echo "skip  blackbox: Super+Shift+q (no wmctrl)"
	fi
	key super+1
	# the menu opens centered on the pointer; Quit is its last item, 268 px below (Go Mono 11)
	xdotool mousemove 300 120 click 3; sleep 1
	[ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; import -window root "$SHOTS/blackbox-menu.png"; }
	xdotool mousemove 300 388 click 1
	check "blackbox: Menu > Quit ends the session" waitfor ended
}
