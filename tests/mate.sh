# mate: theme, wallpaper, panel launcher, keys, workspaces and logout (1280x720)
# without a system bus and outside OpenBSD: services complain, and Ubuntu adds its own noise
ignore='Could not connect(:| to (ConsoleKit|Systemd):)|system_bus_socket|system bus|settings-overlay|No such schema .(net\.launchpad|org\.mate\.pluma)'
pixel() { import -window root -crop "1x1+$1+$2" -depth 8 txt:- | grep -q "#$3"; }
# a corner without windows or icons must look like the wallpaper file
picture() {
	import -window root -crop 400x150+400+570 +repage "$T/screen.png" &&
	    convert "$HOME/.local/share/wm-installer/wallpapers/08-planeta.png" -resize 1280x720 -crop 400x150+400+570 +repage "$T/paper.png" &&
	    compare -metric RMSE "$T/screen.png" "$T/paper.png" null: 2>&1 | awk -F"[()]" '{ exit !($2 != "" && $2 < 0.1) }'
}
desktop() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
window_on() { xprop -name probe _NET_WM_DESKTOP | grep -q "= $1\$"; }
caja_up() {	# MATE starts Caja (the desktop) last; without a system bus it takes a while
	i=0; until ps -A -o comm= | grep -q '^caja'; do i=$((i + 1)); [ "$i" -lt 60 ] || return 1; sleep 1; done
}
gone() {
	i=0; until ended; do i=$((i + 1)); [ "$i" -lt 50 ] || return 1; sleep 1; done; echo "      (logout took $i s)"
}
extra() {
	check "mate: Caja draws the desktop" caja_up
	sleep 5
	command -v xdotool >/dev/null || { echo "skip  mate panel and keys (no xdotool)"; return; }
	check "mate: the panel is Gruvbox" waitfor pixel 900 3 282828
	check "mate: the wallpaper is drawn" waitfor picture
	[ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; import -window root "$SHOTS/mate-desktop.png"; }
	key super+Return
	check "mate: Super+Enter starts the terminal" waitfor terminal
	: >"$HOME/terminal"
	xdotool mousemove 263 14 click 1
	check "mate: the panel's Terminal launcher starts it" waitfor terminal
	sleep 1; xdotool mousemove 640 300 click 1; sleep 1
	key super+shift+2
	check "mate: Super+Shift+2 sends the window" waitfor window_on 1
	key super+2
	check "mate: Super+2 shows workspace 2" waitfor desktop 1
	key super+shift+e; sleep 2
	[ -z "${SHOTS:-}" ] || import -window root "$SHOTS/mate-logout.png"
	xdotool mousemove 728 464; sleep 1; xdotool click 1
	check "mate: Super+Shift+e, Log Out ends it" gone
}
