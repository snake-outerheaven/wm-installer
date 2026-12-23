# openbox: keys, the panel started by autostart, workspaces and the root menu
desk() { [ "$(xdotool get_desktop 2>/dev/null)" = "$1" ]; }
extra() {
	if command -v tint2 >/dev/null; then
		check "openbox: autostart starts the tint2 panel" waitfor visible tint2
	fi
	check "openbox: the system pipe menu has items" sh -c 'sh "$HOME/.config/openbox/info.sh" | grep -q "label=\"System: "'
	command -v xdotool >/dev/null || return
	key super+Return
	check "openbox: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "openbox: Super+2 goes to workspace 2" waitfor desk 1
	key super+1
	key super+d
	[ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; import -window root "$SHOTS/openbox-menu.png"; }
	key Up; key Return
	check "openbox: Super+d, Quit ends the session" waitfor ended
}
