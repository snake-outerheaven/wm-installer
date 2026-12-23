# GNOME: settings loaded once, keys and workspaces
# Linux only: gnome-shell crashes without a system bus, so a private one stands in (it ends by itself)
timeout 160 dbus-daemon --session --nofork --address="unix:path=$T/system-bus" 2>/dev/null &
BUS=$!
export DBUS_SYSTEM_BUS_ADDRESS="unix:path=$T/system-bus"
# shellcheck disable=SC2034 # read by test-session.sh
ignore='Gjs-|GLib|WARNING|not found on session bus|No such (interface|file)|org\.freedesktop|parse.*color'
desk() { xprop -root _NET_CURRENT_DESKTOP | grep -q "= $1\$"; }
full() { xprop -id "$(xwininfo -name probe | awk '/Window id/ { print $4 }')" _NET_WM_STATE | grep -q FULLSCREEN; }
gone() { ! visible probe; }
loaded() { [ -f "$HOME/.config/gnome/loaded" ]; }
raise() { xdotool search --name '^probe$' windowactivate >/dev/null 2>&1; sleep 1; }
extra() {
	command -v xdotool >/dev/null || { echo "skip  gnome keys (no xdotool)"; return; }
	check "gnome: the settings were loaded and marked" waitfor loaded
	sleep 5; key Escape; xdotool mousemove 640 400; sleep 1
	key super+Return
	check "gnome: Super+Enter starts the terminal" waitfor terminal
	raise
	key super+f
	check "gnome: Super+f makes the window fullscreen" waitfor full
	key super+f
	key super+2
	check "gnome: Super+2 goes to the second workspace" waitfor desk 1
	key super+1
	check "gnome: Super+1 comes back" waitfor desk 0
	raise
	key super+shift+q
	check "gnome: Super+Shift+q closes the window" waitfor gone
	xterm -T probe -e sleep 90 & PIDS="$! $PIDS"
	sleep 2
	kill "$BUS" 2>/dev/null
}
