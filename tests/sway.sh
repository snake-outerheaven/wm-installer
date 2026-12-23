#!/bin/sh
# sh tests/sway.sh   headless sway with the installed config (test-session.sh runs it)
# Needs sway, waybar, wtype, grim, stow, dbus-run-session. Uses a temporary $HOME.
# tests/labwc.sh and tests/wayfire.sh read the functions above the "sway" part.

check() {	# $1 = description, the rest = a command that must succeed
	what=$1; shift
	if "$@"; then echo "ok    $what"; else echo "FAIL  $what"; FAILS=$((FAILS + 1)); fi
}
waitfor() { i=0; until "$@" >/dev/null 2>&1; do i=$((i + 1)); [ "$i" -lt 15 ] || return 1; sleep 1; done; }
terminal() { [ -s "$HOME/terminal" ]; }
ran() { grep -qx -- "$1" "$HOME/terminal"; }
ended() { ! kill -0 "$SESSION" 2>/dev/null; }
socket() { for s in "$XDG_RUNTIME_DIR"/wayland-?; do [ -S "$s" ] && WAYLAND_DISPLAY=${s##*/}; done; [ -n "${WAYLAND_DISPLAY:-}" ]; }
press() { : >"$HOME/terminal"; wtype "$@" 2>/dev/null; sleep 1; }
super() { press -M logo -k "$1" -m logo; }
shot_saved() { for f in "$HOME"/Downloads/shot-*.png; do [ -s "$f" ] && return 0; done; return 1; }

setup() {	# $1 = name: temporary $HOME, installed, with fake programs
	T=$(mktemp -d /tmp/wm-wayland.XXXXXXXXXX) || exit 2
	trap 'stop; rm -rf "$T"' EXIT
	trap 'exit 1' HUP INT TERM
	export HOME="$T/home"; mkdir "$HOME" "$T/fake" "$T/bin" "$T/run"; chmod 700 "$T/run"
	unset XDG_CONFIG_HOME DISPLAY WAYLAND_DISPLAY SWAYSOCK
	for c in uname:'echo OpenBSD' id:'echo 1000' doas: pkg_info: xdg-user-dirs-update:; do
		printf '#!/bin/sh\n%s\n' "${c#*:}" >"$T/fake/${c%%:*}"; chmod +x "$T/fake/${c%%:*}"
	done
	for c in alacritty firefox dunst copyq swayidle; do
		printf '#!/bin/sh\n' >"$T/bin/$c"; chmod +x "$T/bin/$c"
	done
	# shellcheck disable=SC2016 # expanded by the fake
	echo 'echo "alacritty${*:+ $*}" >>"$HOME/terminal"' >>"$T/bin/alacritty"
	PATH="$T/fake:$PATH" sh "$SRC/install.sh" "$1" >"$HOME/install.log" 2>&1 ||
		{ cat "$HOME/install.log"; echo "FAIL  $1: install"; exit 1; }
	PATH="$T/bin:$PATH"
}
start() {	# $1 = name: the start file, as from a console, on a headless output
	XDG_RUNTIME_DIR="$T/run" WLR_BACKENDS=headless WLR_RENDERER=pixman WLR_LIBINPUT_NO_DEVICES=1 \
		timeout 80 sh "$HOME/.config/wm-installer/start/$1.wayland" >"$HOME/log" 2>&1 & SESSION=$!
	export XDG_RUNTIME_DIR="$T/run"
	check "$1: the start file starts it" waitfor socket
	export WAYLAND_DISPLAY
	sleep 4
}
stop() { [ -z "${SESSION:-}" ] || kill "$SESSION" 2>/dev/null; SESSION=""; sleep 1; }
finish() { [ -z "${SHOTS:-}" ] || { mkdir -p "$SHOTS"; grim "$SHOTS/$1.png"; }; }

[ -z "${LIB:-}" ] || return 0

# sway
set -u
SRC=$(CDPATH='' cd "$(dirname "$0")/.." && pwd -P) || exit 2
FAILS=0
for c in sway wtype grim stow dbus-run-session; do
	command -v "$c" >/dev/null || { echo "skip  sway: $c is not installed"; exit 0; }
done
setup sway
focused() { swaymsg -t get_workspaces -p | grep -q "^Workspace $1 (focused)"; }
check "sway: the config passes sway -C" sh -c 'WLR_BACKENDS=headless WLR_RENDERER=pixman XDG_RUNTIME_DIR="$1" sway -C -c "$HOME/.config/sway/config" >"$HOME/check.log" 2>&1 && ! grep -q "Error on line" "$HOME/check.log"' sh "$T/run"
start sway
for s in "$T"/run/sway-ipc.*.sock; do export SWAYSOCK="$s"; done
super Return
check "sway: Super+Enter starts the terminal" waitfor terminal
super 2
check "sway: Super+2 goes to the second workspace" focused 2
super 1
super d; press -k f
check "sway: menu (Super+d), f opens ranger" waitfor ran "alacritty -e ranger"
press -k Print
check "sway: Print saves a screenshot in ~/Downloads" waitfor shot_saved
finish sway
if grep -E 'Error on line|Unknown/invalid command' "$HOME/log"; then check "sway: no config errors in the log" false; fi
super d; press -k q
check "sway: menu, q ends the session" waitfor ended
[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
