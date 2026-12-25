#!/bin/sh
# test-session.sh - installs each one in a temporary $HOME and starts the real ~/.xinitrc
# on a virtual screen
#   sh test-session.sh              every one whose program is installed; the others are skipped
#   sh test-session.sh cwm fvwm     only these
#   SHOTS=dir sh test-session.sh    also saves dir/NAME.png (needs ImageMagick)
# Needs stow, Xvfb, xterm and xwininfo; xdotool and ImageMagick for some of tests/*.sh.
# It does not touch your session.
#
# tests/NAME.sh, if there is one, is read before that session and may set
#   ignore='regex'   lines of the log that are not errors
#   extra() { }      more checks, with the session open and a window called "probe"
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
export DISPLAY="${TEST_DISPLAY:-:93}" DBUS_SESSION_BUS_ADDRESS=none
FAILS=0

# the installer runs for real, with fake packages
mkdir "$T/fake" "$T/bin"
fake() { printf '#!/bin/sh\n%s\n' "$2" >"$T/$1"; chmod +x "$T/$1"; }
fake fake/uname 'echo OpenBSD'
fake fake/id 'echo 1000'
for c in doas pkg_info xdg-user-dirs-update; do fake "fake/$c" 'exit 0'; done
# programs that would talk to the running session, or that only need to be seen starting
for c in dunst copyq xidle i3status; do fake "bin/$c" 'exit 0'; done
# the fvwm of OpenBSD base is 2.2.5, and what others call fvwm cannot read its config:
# elsewhere, FVWM=path to one built from xenocara/app/fvwm, or it is skipped
[ -z "${FVWM:-}" ] || fake bin/fvwm "exec '$FVWM'"
fake bin/feh 'for a; do :; done; [ -f "$a" ] && echo "$a" >"$HOME/feh"
command -v display >/dev/null && display -window root "$a"'
PATH="$T/bin:$PATH"

check() {	# $1 = description, the rest = a command that must succeed
	what=$1; shift
	if "$@"; then echo "ok    $what"; else echo "FAIL  $what"; FAILS=$((FAILS + 1)); fi
}
waitfor() { i=0; until "$@"; do i=$((i + 1)); [ "$i" -lt 15 ] || return 1; sleep 1; done; }
screen_up() { xdpyinfo >/dev/null 2>&1; }
# the session's own process, because every start file ends in exec
running() { case "$(ps -o comm= -p "$SESSION" 2>/dev/null)" in "$1"*) ;; *) return 1 ;; esac; }
visible() { xwininfo -name "$1" 2>/dev/null | grep -q 'Map State: IsViewable'; }
framed() { xwininfo -name "$1" -tree 2>/dev/null | grep 'Parent window id' | grep -qv 'root window'; }
colors() { [ "$(import -window root "$T/s.png" && identify -format %k "$T/s.png")" -gt 20 ]; }
paper() { grep -q "/$1\$" "$HOME/feh" 2>/dev/null; }
same() { [ "$1" = "$2" ]; }
ended() { ! kill -0 "$SESSION" 2>/dev/null; }
terminal() { [ -s "$HOME/terminal" ]; }
new_xterm() {	# the id of the xterm that is not probe
	xdotool search --onlyvisible --class XTerm | grep -vx "$(xdotool search --name '^probe$')" | tail -1
}
close_new() { xdotool windowkill "$(new_xterm)"; sleep 1; }
on_probe() { xdotool mousemove --window "$(xdotool search --name '^probe$')" 40 40; sleep 1; }
gone() { ! visible "$1"; }
xterms() { [ "$(xdotool search --onlyvisible --class XTerm | wc -l)" -eq "$1" ]; }
# $1 = the key of the second workspace, $2 = of the first, $3 = sends a window to the second
workspaces() {
	key "$1"; check "$name: $1 leaves the windows behind" waitfor gone probe
	key "$2"; check "$name: $2 brings them back" waitfor visible probe
	close_new; on_probe; key "$3"; check "$name: $3 sends the window" waitfor gone probe
	key "$1"; check "$name: and it is there" waitfor visible probe
	on_probe; key super+shift+q; check "$name: Super+Shift+q closes it" waitfor gone probe
	key "$2"
}
shots() { [ "$(ls "$HOME/Downloads" 2>/dev/null | wc -l)" -eq "$1" ]; }
# Print takes the screen; Super+Print, held for a while as a person does, waits for an area
screenshots() {
	key Print; check "$name: Print saves the screen" waitfor shots 1
	xdotool keydown super keydown Print; sleep 0.5; xdotool keyup Print keyup super; sleep 1
	xdotool mousemove 300 200 mousedown 1; sleep 0.3; xdotool mousemove 400 260; sleep 0.3
	xdotool mousemove 500 300; sleep 0.3; xdotool mouseup 1
	check "$name: Super+Print saves an area" waitfor shots 2
	command -v identify >/dev/null && check "$name: and only the area" \
	    same "$(identify -format '%w ' "$HOME"/Downloads/*.png | tr ' ' '\n' | sort -n | sed -n '/./p' | head -1)" 200
}
has_xterm() { [ -n "$(new_xterm)" ]; }
# Super+Enter opens a real xterm; typing, and pasting with Ctrl+Shift+V, reach its shell
terminal_works() {
	key super+Return
	check "$name: Super+Enter opens a terminal" waitfor has_xterm || return
	xdotool mousemove --window "$(new_xterm)" 100 60; sleep 1
	xdotool type "echo typed >$HOME/terminal"; xdotool key Return
	check "$name: and it takes the keyboard" waitfor terminal
	command -v xclip >/dev/null || return
	: >"$HOME/terminal"; printf 'echo pasted >%s' "$HOME/terminal" | xclip -selection clipboard
	key ctrl+shift+v; xdotool key Return
	check "$name: Ctrl+Shift+V pastes" waitfor terminal
}

field() { sed -n "s/^# $1: *//p" "$START"; }
key() { xdotool key "$1"; sleep 1; }

session() {	# $1 = the name; $2 = the process that must run
	HOME="$T/home-$1"; export HOME; mkdir "$HOME"
	if ! PATH="$T/fake:$PATH" sh "$SRC/install.sh" "$1" >"$HOME/install.log" 2>&1; then
		cat "$HOME/install.log"; check "$1: install" false; return 1
	fi
	Xvfb "$DISPLAY" -screen 0 1280x720x24 -noreset >/dev/null 2>&1 & PIDS=$!
	waitfor screen_up || { echo "FAIL  Xvfb did not start on $DISPLAY"; exit 2; }
	sh "$HOME/.xinitrc" >"$HOME/log" 2>&1 & SESSION=$!; PIDS="$SESSION $PIDS"
	check "$1: ~/.xinitrc runs $2" waitfor running "$2"
	xterm -T probe -e sleep 90 & PIDS="$! $PIDS"
	check "$1: a window opens" waitfor visible probe
}

[ $# -gt 0 ] || set -- $(sh "$SRC/install.sh" -l | awk '{ print $1 }')
for name; do
	START=$(echo "$SRC/wm/$name/.config/wm-installer/start/$name.wm")
	[ -f "$START" ] || { echo "FAIL  $name: there is no such name"; FAILS=$((FAILS + 1)); continue; }
	# every start file has the line: command -v PROGRAM >/dev/null || return
	prog=$(sed -n 's/^command -v \([^ ]*\) .*|| return.*/\1/p' "$START" | head -1)
	command -v "$prog" >/dev/null || { echo "skip  $name: $prog is not installed"; continue; }
	if [ "$name" = fvwm ] && [ -z "${FVWM:-}" ] && [ "$(uname -s)" != OpenBSD ]; then
		echo "skip  fvwm: not the one of OpenBSD (see FVWM in this file)"; continue
	fi
	ignore='^$'
	extra() { :; }
	# shellcheck disable=SC1090 # one per name
	[ -f "$SRC/tests/$name.sh" ] && . "$SRC/tests/$name.sh"
	if session "$name" "$prog"; then
		w=$(field wallpaper); w=${w:+wallpapers/$w}
		check "$name: the wallpaper is set" waitfor paper "wm-installer/${w:-wallpaper}.png"
		command -v xdotool >/dev/null && terminal_works
		command -v xdotool >/dev/null && command -v scrot >/dev/null && screenshots
		if [ -n "${SHOTS:-}" ]; then mkdir -p "$SHOTS"; sleep 3; import -window root "$SHOTS/$name.png"; fi
		extra
		ended || check "$name: still running" running "$prog"
		if grep -iE 'syntax|parse|unknown|no such|not found' "$HOME/log" | grep -vE "$ignore"; then
			check "$name: no errors in the log" false
		fi
	fi
	stop; sleep 1
done
if [ $# -gt 1 ] && command -v cwm >/dev/null; then	# a choice that is not installed: cwm
	HOME="$T/home-cwm-again"; export HOME; mkdir "$HOME"
	PATH="$T/fake:$PATH" sh "$SRC/install.sh" cwm >/dev/null 2>&1
	echo missing-wm >"$HOME/.config/wm-installer/wm"
	Xvfb "$DISPLAY" -screen 0 1280x720x24 -noreset >/dev/null 2>&1 & PIDS=$!
	waitfor screen_up; sh "$HOME/.xinitrc" >/dev/null 2>&1 & SESSION=$!; PIDS="$SESSION $PIDS"
	check "a missing choice starts cwm" waitfor running cwm
	stop
fi
[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
