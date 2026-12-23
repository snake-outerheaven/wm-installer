# wmaker: keys from the root menu and the defaults, workspaces and quit
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
gone() { ! visible probe; }
extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "wmaker: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "wmaker: Super+2 goes to the second workspace" waitfor desk 1
	check "wmaker: the window stays on the first one" waitfor gone
	key super+1
	check "wmaker: Super+1 comes back" waitfor desk 0
	xdotool search --name '^probe$' windowactivate 2>/dev/null; sleep 1
	key super+shift+q
	check "wmaker: Super+Shift+Q closes the window" waitfor gone
	xterm -T probe -e sleep 60 & PIDS="$! $PIDS"
	waitfor visible probe
	if [ -n "${SHOTS:-}" ]; then	# the session before quitting: NAME.png is taken after
		mkdir -p "$SHOTS"; xdotool mousemove 900 560 click 3; sleep 1
		import -window root "$SHOTS/wmaker-open.png"; key Escape
	fi
	key super+shift+e; key Return
	check "wmaker: Super+Shift+E and Enter quit" waitfor ended
}
