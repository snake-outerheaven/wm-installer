# herbstluftwm: terminal key, tags, panel, quit
panel() { xwininfo -name bar >/dev/null 2>&1; }
extra() {
	command -v xdotool >/dev/null || return
	key super+Return
	check "herbstluftwm: Super+Enter starts the terminal" waitfor terminal
	if command -v lemonbar >/dev/null; then
		check "herbstluftwm: the panel is up" waitfor panel
	fi
	key super+2
	check "herbstluftwm: Super+2 goes to tag II" same "$(herbstclient attr tags.focus.name)" II
	key super+1
	key super+shift+e
	check "herbstluftwm: Super+Shift+E quits" waitfor ended
}
