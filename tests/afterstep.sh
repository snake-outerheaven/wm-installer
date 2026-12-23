# afterstep: keys from the feel file, desks, close and quit
# shellcheck disable=SC2034 # read by test-session.sh
ignore='system_bus_socket'	# no system D-Bus in the test
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
gone() { ! visible probe; }
# AfterStep leaves windows of other desks mapped: ask which desk the window is on
on() { xprop -name "$1" _NET_WM_DESKTOP | grep -q "= $2\$"; }
# window keys act on the window under the pointer
over() { xdotool mousemove --window "$(xdotool search --name "^$1\$" | head -1)" 30 30; sleep 1; }
extra() {
	command -v xdotool >/dev/null || return
	check "afterstep: the window gets a frame" waitfor framed probe
	sleep 2
	key super+Return
	check "afterstep: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "afterstep: Super+2 goes to the second desk" waitfor desk 1
	key super+1
	check "afterstep: Super+1 comes back" waitfor desk 0
	xterm -T mover -geometry 40x10+300+200 -e sleep 90 & PIDS="$! $PIDS"
	waitfor framed mover; over mover
	key super+shift+2
	check "afterstep: Super+Shift+2 sends the window to the second desk" waitfor on mover 1
	if [ -n "${SHOTS:-}" ]; then	# the session before quitting: NAME.png is taken after
		mkdir -p "$SHOTS"; xdotool mousemove 250 500 click 1; sleep 2
		import -window root "$SHOTS/afterstep-open.png"; key Escape
	fi
	over probe
	key super+shift+q
	check "afterstep: Super+Shift+Q closes the window" waitfor gone
	key super+shift+e
	check "afterstep: Super+Shift+E quits" waitfor ended
}
