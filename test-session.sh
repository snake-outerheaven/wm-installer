#!/bin/sh
# test-session.sh - starts the real ~/.xinitrc of each window manager on a virtual screen
#   sh test-session.sh         every WM that is installed; the others are skipped
#   sh test-session.sh amiwm   only this one
# Needs stow, Xvfb, xterm and xwininfo; with xdotool and ImageMagick it also tests the
# amiwm menu and wallpaper. It uses a temporary $HOME and does not touch your session.
set -u
SRC=$(CDPATH='' cd "$(dirname "$0")" && pwd -P) || exit 2
export PATH="$PATH:/usr/X11R6/bin"
for c in stow Xvfb xterm xwininfo xdpyinfo; do
	command -v "$c" >/dev/null || { echo "$c is missing" >&2; exit 2; }
done
T=$(mktemp -d "${TMPDIR:-/tmp}/wm-session.XXXXXXXXXX") || exit 2
PIDS=""
stop() { [ -z "$PIDS" ] || kill $PIDS 2>/dev/null; PIDS=""; }
trap 'stop; rm -rf "$T"' EXIT
trap 'exit 1' HUP INT TERM
unset XDG_CONFIG_HOME XAUTHORITY
# (xbindkeys is the real one, when installed)
export DISPLAY="${TEST_DISPLAY:-:93}" DBUS_SESSION_BUS_ADDRESS=none
FAILS=0

# programs that would talk to the running session, or that only need to be seen starting
mkdir "$T/bin"
for c in dunst copyq xidle i3status; do printf '#!/bin/sh\nexit 0\n' >"$T/bin/$c"; done
printf '#!/bin/sh\necho started >>"$HOME/terminal"\n' >"$T/bin/alacritty"
printf '#!/bin/sh\nfor a; do :; done; [ -f "$a" ] && echo "$a" >"$HOME/feh"\n' >"$T/bin/feh"
chmod +x "$T/bin"/*
PATH="$T/bin:$PATH"

check() {	# $1 = description, the rest = a command that must succeed
	what=$1; shift
	if "$@"; then echo "ok    $what"; else echo "FAIL  $what"; FAILS=$((FAILS + 1)); fi
}
waitfor() { i=0; until "$@"; do i=$((i + 1)); [ "$i" -lt 15 ] || return 1; sleep 1; done; }
screen_up() { xdpyinfo >/dev/null 2>&1; }
running() { [ "$(ps -o comm= -p "$SESSION" 2>/dev/null)" = "$1" ]; }
visible() { xwininfo -name "$1" 2>/dev/null | grep -q 'Map State: IsViewable'; }
framed() { xwininfo -name "$1" -tree 2>/dev/null | grep 'Parent window id' | grep -qv 'root window'; }
colors() { [ "$(import -window root "$T/s.png" && identify -format %k "$T/s.png")" -gt 20 ]; }
paper() { grep -q "/$1\$" "$HOME/feh" 2>/dev/null; }
same() { [ "$1" = "$2" ]; }
screen_of() {	# the name of the amiwm screen that holds the window $1
	xwininfo -root -tree | awk -v w="\"$1\"" 'match($0, /"Workbench[ IVX]*"/) { s = substr($0, RSTART + 1, RLENGTH - 2) }
	    index($0, w) { print s; exit }'
}
ended() { ! running amiwm; }
terminal() { [ -s "$HOME/terminal" ]; }

session() {	# $1 = what is written as the choice, $2 = the WM that must run, the rest = stow packages
	choice=$1 wm=$2; shift 2
	HOME="$T/home-$choice"; export HOME; mkdir -p "$HOME/.config/wm-installer"
	echo "$choice" >"$HOME/.config/wm-installer/wm"
	stow --no-folding -d "$SRC" -t "$HOME" "$@" || return 1
	Xvfb "$DISPLAY" -screen 0 1280x720x24 -noreset >/dev/null 2>&1 & PIDS=$!
	waitfor screen_up || { echo "FAIL  Xvfb did not start on $DISPLAY"; exit 2; }
	sh "$HOME/.xinitrc" >"$HOME/log" 2>&1 & SESSION=$!; PIDS="$SESSION $PIDS"
	check "$choice: ~/.xinitrc runs $wm" waitfor running "$wm"
	xterm -T probe -e sleep 60 & PIDS="$! $PIDS"
	check "$choice: a window opens" waitfor visible probe
}

for wm in ${1:-cwm i3 amiwm}; do
	command -v "$wm" >/dev/null || { echo "skip  $wm is not installed"; continue; }
	session "$wm" "$wm" "$wm" x11
	if [ "$wm" = amiwm ]; then
		check "amiwm: the window gets a frame" waitfor framed probe
		if command -v display >/dev/null && command -v import >/dev/null; then
			check "amiwm: the wallpaper is on the backdrop" waitfor colors
		else echo "skip  amiwm wallpaper (no ImageMagick)"; fi
		check "amiwm: four screens" same "$(xwininfo -root -children | grep -c '"Workbench')" 4
		if command -v xdotool >/dev/null; then
			# Tools menu, first item of ours (the second line)
			xdotool mousemove 300 8 mousedown 3; sleep 1
			xdotool mousemove 250 8; sleep 1
			xdotool mousemove 260 42; sleep 1; xdotool mouseup 3
			check "amiwm: Tools > Terminal starts it" waitfor terminal
			if command -v xbindkeys >/dev/null; then
				rm -f "$HOME/terminal"; xdotool key super+Return
				check "amiwm: Super+Enter starts the terminal" waitfor terminal
			else echo "skip  amiwm keys (no xbindkeys)"; fi
			xdotool mousemove 1268 8 click 1; sleep 1
			xterm -T second -e sleep 60 & PIDS="$! $PIDS"
			waitfor visible second
			check "amiwm: the bar button changes the screen" same "$(screen_of second)" "Workbench II"
			# Screens menu, first item
			xdotool mousemove 700 8 mousedown 3; sleep 1
			xdotool mousemove 300 8; sleep 1
			xdotool mousemove 300 26; sleep 1; xdotool mouseup 3; sleep 1
			check "amiwm: Screens > New Screen makes one" same "$(xwininfo -root -children | grep -c '"New Screen"')" 1
			check "amiwm: still running" running amiwm
			# Tools menu, last item
			xdotool mousemove 300 8 mousedown 3; sleep 1
			xdotool mousemove 250 8; sleep 1
			xdotool mousemove 260 184; sleep 1; xdotool mouseup 3; sleep 2
			check "amiwm: Tools > End session ends it" ended
		else echo "skip  amiwm menu (no xdotool)"; fi
	else
		check "$wm: the default wallpaper is set" waitfor paper share/wm-installer/wallpaper.png
	fi
	[ "$wm" = amiwm ] || check "$wm: still running" running "$wm"
	grep -iE 'syntax|parse|unknown|no such' "$HOME/log" && { echo "FAIL  $wm: errors in the log"; FAILS=$((FAILS + 1)); }
	stop; sleep 1
done
if [ $# -eq 0 ] && command -v cwm >/dev/null; then
	session missing-wm cwm x11 cwm
	stop
fi
[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
