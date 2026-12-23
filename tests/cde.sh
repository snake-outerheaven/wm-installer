# CDE: dtwm keys and workspaces
cde_workspace() { xprop -root _DT_WORKSPACE_CURRENT | awk '{ print $NF }'; }
on_workspace() { [ "$(cde_workspace)" = "$1" ]; }
extra() {
	command -v xdotool >/dev/null || return
	check "cde: the wallpaper is set" waitfor paper "wm-installer/wallpaper.*png"
	key super+Return
	check "cde: Super+Enter starts the terminal" waitfor terminal
	key super+2
	check "cde: Super+2 goes to the second workspace" waitfor on_workspace ws1
}
