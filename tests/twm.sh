# twm: keys and the root menu
twm_on_probe() {	# twm focus and window keys follow the pointer
	xdotool mousemove --window "$(xwininfo -name probe | awk '/Window id/ { print $4 }')" 30 30; sleep 1
}
twm_menu() {	# $1 = y of the item in the menu opened at 1100,200
	xdotool mousemove 1100 200 mousedown 1; sleep 1
	xdotool mousemove 1100 "$1"; sleep 1; xdotool mouseup 1; sleep 1
}
twm_gone() { ! visible probe; }
new_xterms() {	# the ids of the xterms (probe is closed by then)
	xdotool search --onlyvisible --class XTerm
}
xterms() { [ "$(new_xterms | wc -l)" -eq "$1" ]; }
extra() {
	check "twm: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || return
	check "twm: the window list is up" waitfor visible "TWM Icon Manager"
	twm_on_probe; key super+shift+q
	check "twm: Super+Shift+q closes the window" waitfor twm_gone
	key super+Return
	check "twm: Super+Enter opens a terminal" waitfor xterms 1
	xdotool mousemove --window "$(new_xterms)" 100 60; sleep 1
	xdotool type "echo typed >$HOME/terminal"; xdotool key Return
	check "twm: and it takes the keyboard" waitfor terminal
	twm_menu 219
	check "twm: root menu > Terminal opens one" waitfor xterms 2
	twm_menu 428
	check "twm: root menu > End session ends it" waitfor ended
}
