# fvwm 2.2.5: the pager, the pages and the root menu
ignore="Couldn't find pixmap|couldn't load pixmap"
fvwm_menu() {	# $1 = y of the item in the menu opened at 700,400
	xdotool mousemove 700 400 click 1; sleep 1
	xdotool mousemove 700 "$1"; sleep 1; xdotool click 1; sleep 1
}
pager_geometry() {	# size and corner of the original (1280x720)
	xwininfo -root -tree | grep '"FvwmPager" "FvwmModule"' | grep -q '"OpenBSD".* 80x57+.*+1192+653$'
}
# the windows of the other pages stay mapped, outside the screen
at() {
	xwininfo -name probe | awk '/Absolute.*X/ { x = $4 } /Absolute.*Y/ { y = $4 }
	    END { print (x < 0 ? "left" : x < 1280 ? "here" : "right") (y < 720 ? "" : "-below") }'
}
probe_at() { [ "$(at)" = "$1" ]; }
extra() {
	check "fvwm: the window gets a frame" waitfor framed probe
	check "fvwm: the pager is as in the default config" waitfor pager_geometry
	command -v xdotool >/dev/null || return
	key super+2; check "fvwm: Super+2 is the page to the right" waitfor probe_at left
	key super+1; check "fvwm: Super+1 comes back" waitfor probe_at here
	close_new; on_probe; key super+shift+5
	check "fvwm: Super+Shift+5 sends the window to the middle page" waitfor probe_at right-below
	key super+5; check "fvwm: and it is there" waitfor probe_at here
	on_probe; key super+shift+q; check "fvwm: Super+Shift+q closes it" waitfor gone probe
	key super+1; fvwm_menu 417
	check "fvwm: root menu > XTerm opens one" waitfor xterms 1
	fvwm_menu 630
	check "fvwm: root menu > Exit asks first" waitfor visible QuitVerify
	xdotool mousemove $(xwininfo -name QuitVerify | awk '/Absolute/ { print $4 + (/X/ ? 36 : 45) }')
	sleep 2; xdotool click 1; sleep 1; xdotool click 1
	check "fvwm: and Exit ends the session" waitfor ended
}
