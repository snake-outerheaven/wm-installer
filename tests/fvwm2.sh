# fvwm2: front panel, keys, workspaces and menu (1280x720)
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
hidden() { ! visible "$1"; }
extra() {
	check "fvwm2: the front panel is up" waitfor visible Painel
	check "fvwm2: the panel clock is swallowed" waitfor framed relogio
	command -v xdotool >/dev/null || { echo "skip  fvwm2 keys and clicks (no xdotool)"; return; }
	sleep 2
	key super+Return
	check "fvwm2: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"
	xdotool mousemove 315 683 click 1; sleep 1
	check "fvwm2: the terminal icon of the panel starts it" waitfor terminal
	key super+2
	check "fvwm2: Super+2 goes to the second workspace" waitfor desk 1
	check "fvwm2: and the window stays in the first" waitfor hidden probe
	xdotool mousemove 562 652 click 1; sleep 1
	check "fvwm2: the panel button goes back" waitfor desk 0
	[ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; import -window root "$SHOTS/fvwm2.png"; SHOTS=""; }
	# the menu opens with Super+d; the last item is End session
	key super+d; key Up; key Return
	check "fvwm2: menu > End session ends it" waitfor ended
}
