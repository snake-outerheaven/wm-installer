# fvwm3: side panel, pager, keys and menu (1280x720)
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
hidden() { ! visible "$1"; }
# the pager window is named after the current workspace: look for its class
pager() { xwininfo -root -tree | grep -q '("FvwmPager" "FvwmPager")'; }
extra() {
	check "fvwm3: the side panel is up" waitfor visible SidePanel
	check "fvwm3: the panel clock is swallowed" waitfor framed xclock
	check "fvwm3: the pager is in the panel" pager
	command -v xdotool >/dev/null || { echo "skip  fvwm3 keys and clicks (no xdotool)"; return; }
	sleep 2
	key super+Return
	check "fvwm3: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"
	# the "Terminal" button of the panel
	xdotool mousemove 1158 420 click 1; sleep 1
	check "fvwm3: the Terminal button of the panel starts it" waitfor terminal
	key super+2
	check "fvwm3: Super+2 goes to the second workspace" waitfor desk 1
	check "fvwm3: and the window stays in the first" waitfor hidden probe
	key super+1
	check "fvwm3: Super+1 goes back" waitfor desk 0
	[ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; import -window root "$SHOTS/fvwm3.png"; SHOTS=""; }
	# menu: the last item is Session, its last item is End session
	key super+d; key Up; key Right; key Up; key Return
	check "fvwm3: menu > Session > End session ends it" waitfor ended
}
