# xfce: theme, wallpaper, panel menu, keys, workspaces and logout (1280x720)
# without a system bus (and outside OpenBSD) the services that need it complain
ignore='Could not connect: No such file|system_bus_socket|system bus|pm-is-supported'
pixel() { import -window root -crop "1x1+$1+$2" -depth 8 txt:- | grep -q "#$3"; }
# a corner without windows or icons must look like the wallpaper file
picture() {
	import -window root -crop 400x150+400+570 +repage "$T/screen.png" &&
	    convert "$HOME/.local/share/wm-installer/wallpapers/02-cidade.png" -resize 1280x720 -crop 400x150+400+570 +repage "$T/paper.png" &&
	    compare -metric RMSE "$T/screen.png" "$T/paper.png" null: 2>&1 | awk -F"[()]" '{ exit !($2 != "" && $2 < 0.1) }'
}
desktop() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
window_on() { xprop -name probe _NET_WM_DESKTOP | grep -q "= $1\$"; }
extra() {
	command -v xdotool >/dev/null || { echo "skip  xfce menu and keys (no xdotool)"; return; }
	check "xfce: the panel is Gruvbox" waitfor pixel 600 3 282828
	check "xfce: the wallpaper is drawn" waitfor picture
	[ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; import -window root "$SHOTS/xfce-desktop.png"; }
	key super+Return
	check "xfce: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"
	xdotool mousemove 25 14 click 1; sleep 2
	xdotool mousemove 53 49 click 1
	check "xfce: Menu > Terminal starts it" waitfor terminal
	sleep 1; xdotool mousemove 300 200 click 1; sleep 1
	key super+shift+2
	check "xfce: Super+Shift+2 sends the window" waitfor window_on 1
	key super+2
	check "xfce: Super+2 shows workspace 2" waitfor desktop 1
	key super+shift+e; sleep 2
	xdotool mousemove 534 355; sleep 1; xdotool click 1
	check "xfce: Super+Shift+e, Log Out ends it" waitfor ended
}
