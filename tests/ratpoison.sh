# ratpoison: keys, frames, workspaces and the menu
rp() { ratpoison -d "$DISPLAY" -c "$1" 2>/dev/null; }
frames() { [ "$(rp fdump | grep -o '(frame' | grep -c .)" -eq "$1" ]; }
ws_is() { [ "$(rp 'getenv wspl')" = "$1" ]; }
shown_no() { ! visible "$1"; }
gone() { ! xwininfo -name "$1" >/dev/null 2>&1; }
menu() {	# $1 = what to type in the menu
	key super+m; xdotool type "$1"; sleep 1; key Return
}
extra() {
	command -v xdotool >/dev/null || { echo "skip  ratpoison keys and menu (no xdotool)"; return; }
	check "ratpoison: three frames" waitfor frames 3
	check "ratpoison: rpws made the workspaces" waitfor ws_is 1
	: >"$HOME/terminal"; key super+Return
	check "ratpoison: Super+Enter starts the terminal" waitfor terminal
	key super+shift+2
	check "ratpoison: Super+Shift+2 takes the window to workspace 2" waitfor ws_is 2
	check "ratpoison: and it is shown there" waitfor visible probe
	key super+1
	check "ratpoison: Super+1 comes back, without it" waitfor ws_is 1
	check "ratpoison: it stayed on workspace 2" waitfor shown_no probe
	key super+2
	key super+shift+q
	check "ratpoison: Super+Shift+q closes the window" waitfor gone probe
	command -v dmenu >/dev/null || { echo "skip  ratpoison menu (no dmenu)"; return; }
	: >"$HOME/terminal"; menu Terminal
	check "ratpoison: menu > Terminal starts it" waitfor terminal
	check "ratpoison: still running" running ratpoison
	menu "End session"
	check "ratpoison: menu > End session ends it" waitfor ended
}
