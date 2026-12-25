# fvwm: the pager, the desks and the root menu
fvwm_menu() {	# $1 = y of the item in the menu opened at 1100,400
	xdotool mousemove 1100 400 click 1; sleep 1
	xdotool mousemove 1100 "$1"; sleep 1; xdotool click 1; sleep 1
}
pager_small() { [ "$(xwininfo -name I | awk '/Width/ { print $2 }')" -le 210 ]; }
extra() {
	check "fvwm: the window gets a frame" waitfor framed probe
	check "fvwm: the pager is up" waitfor visible "I"
	check "fvwm: the pager is small" pager_small
	command -v xdotool >/dev/null || return
	workspaces super+2 super+1 super+shift+2
	fvwm_menu 422
	check "fvwm: root menu > Terminal opens one" waitfor xterms 1
	fvwm_menu 606
	check "fvwm: root menu > End session ends it" waitfor ended
}
