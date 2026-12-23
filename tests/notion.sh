# notion: fixed frames, keys, workspaces and the menu
flux() { notionflux -e "$1" 2>/dev/null | tr -d '"\n'; }
# frames on the current workspace, and its index from 0
frames_are() {
	[ "$(flux 'local function c(r) if obj_is(r,"WFrame") then return 1 end local n=0; if r.managed_i then r:managed_i(function(x) n=n+c(x) return true end) end return n end; return string.format("%d", c(ioncore.find_screen_id(0):mx_current()))')" = "$1" ]
}
ws_is() {
	[ "$(flux 'local s=ioncore.find_screen_id(0); return string.format("%d", s:get_index(s:mx_current()))')" = "$1" ]
}
shown_no() { ! visible "$1"; }
extra() {
	check "notion: the window gets a frame" waitfor framed probe
	command -v xdotool >/dev/null || { echo "skip  notion keys and menu (no xdotool)"; return; }
	check "notion: the first workspace has three frames" waitfor frames_are 3
	: >"$HOME/terminal"; key super+Return
	check "notion: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "notion: Super+2 goes to workspace 2" waitfor ws_is 1
	key super+1
	check "notion: Super+1 comes back" waitfor ws_is 0
	key super+shift+2
	check "notion: Super+Shift+2 takes the window away" waitfor shown_no probe
	key super+2
	check "notion: and it is on workspace 2" waitfor visible probe
	key super+1
	: >"$HOME/terminal"; key F12; key Return
	check "notion: menu > Terminal starts it" waitfor terminal
	check "notion: still running" running notion
	key F12; key Up; key Return; sleep 1; key Up; key Return
	check "notion: menu > Session > End session ends it" waitfor ended
}
