# awesome: keys, menu, tags, quit
# warnings: no system D-Bus here; xinitrc's children end under awesome ("Unknown child")
ignore='system_bus_socket|Unknown child'
desktop() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
gone() { ! visible probe; }
extra() {
	command -v xdotool >/dev/null || { echo "skip  awesome keys (no xdotool)"; return; }
	key super+Return
	check "awesome: Super+Enter starts the terminal" waitfor terminal
	rm -f "$HOME/terminal"
	key super+d; key Down
	if [ -n "${SHOTS:-}" ]; then mkdir -p "$SHOTS"; import -window root "$SHOTS/awesome-menu.png"; fi
	key Return
	check "awesome: menu > Terminal starts it" waitfor terminal
	key super+2
	check "awesome: Super+2 goes to tag II" waitfor desktop 1
	key super+1
	check "awesome: Super+1 goes back" waitfor desktop 0
	key super+Shift+q
	check "awesome: Super+Shift+q closes the window" waitfor gone
	key super+d; key Up; key Return
	check "awesome: menu > End session ends it" waitfor ended
}
