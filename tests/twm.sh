# twm: the window list and the root menu
twm_menu() {	# $1 = y of the item in the menu opened at 1100,200
	xdotool mousemove 1100 200 mousedown 1; sleep 1
	xdotool mousemove 1100 "$1"; sleep 1; xdotool mouseup 1; sleep 1
}
extra() {
	check "twm: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || return
	check "twm: the window list is up" waitfor visible "TWM Icon Manager"
	close_new; on_probe; key super+shift+q
	check "twm: Super+Shift+q closes the window" waitfor gone probe
	twm_menu 219
	check "twm: root menu > Terminal opens one" waitfor xterms 1
	twm_menu 428
	check "twm: root menu > End session ends it" waitfor ended
}
