# fluxbox: keys, workspaces and the root menu
desk() { [ "$(xdotool get_desktop 2>/dev/null)" = "$1" ]; }
extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "fluxbox: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "fluxbox: Super+2 goes to workspace 2" waitfor desk 1
	key super+1
	key super+d
	[ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; import -window root "$SHOTS/fluxbox-menu.png"; }
	key Up; key Return
	check "fluxbox: Super+d, Quit ends the session" waitfor ended
}
