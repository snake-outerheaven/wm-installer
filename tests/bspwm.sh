# bspwm: bar, keys (sxhkd), menu, workspaces, reload, quit
# polybar complains when the X server goes away
ignore='X connection|XCB error'
desktop() { [ "$(bspc query -D -d focused --names 2>/dev/null)" = "$1" ]; }
bars() { xdotool search --class '^polybar$' 2>/dev/null | wc -l | tr -d ' '; }
bar() { [ "$(bars)" -gt 0 ]; }
gone() { ! visible probe; }
extra() {
	command -v polybar >/dev/null && check "bspwm: polybar opens" waitfor bar
	command -v xdotool >/dev/null || { echo "skip  bspwm keys (no xdotool)"; return; }
	command -v sxhkd >/dev/null || { check "bspwm: sxhkd is installed" false; return; }
	key super+Return
	check "bspwm: Super+Enter starts the terminal" waitfor terminal
	if command -v dmenu >/dev/null; then
		rm -f "$HOME/terminal"
		key super+d
		if [ -n "${SHOTS:-}" ]; then mkdir -p "$SHOTS"; import -window root "$SHOTS/bspwm-menu.png"; fi
		key Return
		check "bspwm: menu > terminal starts it" waitfor terminal
	fi
	key super+2
	check "bspwm: Super+2 goes to workspace II" waitfor desktop II
	key super+1
	check "bspwm: Super+1 goes back" waitfor desktop I
	n=$(bars)
	key super+shift+r; sleep 2
	check "bspwm: reload keeps one bar" same "$(bars)" "$n"
	rm -f "$HOME/terminal"
	key super+Return
	check "bspwm: keys still work after reload" waitfor terminal
	xdotool mousemove 640 360; key super+shift+q
	check "bspwm: Super+Shift+q closes the window" waitfor gone
	if [ -n "${SHOTS:-}" ]; then import -window root "$SHOTS/bspwm-end.png"; fi
	key super+shift+e
	check "bspwm: Super+Shift+e ends the session" waitfor ended
}
