# xmonad: terminal key, grid menu, quit
# xmonad.hs is compiled before the start: wait longer for the first checks
waitfor() { i=0; until "$@"; do i=$((i + 1)); [ "$i" -lt 120 ] || return 1; sleep 1; done; }
panel() { xwininfo -name bar >/dev/null 2>&1; }
extra() {
	# shellcheck disable=SC2329 # used by test-session.sh
	waitfor() { i=0; until "$@"; do i=$((i + 1)); [ "$i" -lt 15 ] || return 1; sleep 1; done; }
	command -v xdotool >/dev/null || return
	key super+Return
	check "xmonad: Super+Enter starts the terminal" waitfor terminal
	if command -v lemonbar >/dev/null; then
		check "xmonad: the panel is up" waitfor panel
	fi
	: >"$HOME/terminal"
	key super+g; key Return	# the grid opens on its first item, Terminal
	check "xmonad: the grid menu starts the terminal" waitfor terminal
	key super+2
	check "xmonad: Super+2 goes to workspace II" sh -c 'xprop -root _NET_CURRENT_DESKTOP _XMONAD_LOG | grep -q "  II  %{B- F-}"'
	key super+1
	key super+shift+e
	check "xmonad: Super+Shift+E quits" waitfor ended
}
