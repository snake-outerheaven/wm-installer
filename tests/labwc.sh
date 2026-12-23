#!/bin/sh
# sh tests/labwc.sh   headless labwc with the installed config (test-session.sh skips Wayland)
# Needs labwc, wtype, grim, stow, dbus-run-session. Uses a temporary $HOME.
set -u
SRC=$(CDPATH='' cd "$(dirname "$0")/.." && pwd -P) || exit 2
FAILS=0
# shellcheck disable=SC1091 # the functions
LIB=1 . "$SRC/tests/sway.sh"
for c in labwc wtype grim stow dbus-run-session; do
	command -v "$c" >/dev/null || { echo "skip  labwc: $c is not installed"; exit 0; }
done
setup labwc
if command -v xmllint >/dev/null; then
	check "labwc: rc.xml and menu.xml are XML" xmllint --noout "$HOME/.config/labwc/rc.xml" "$HOME/.config/labwc/menu.xml"
fi
start labwc
super Return
check "labwc: Super+Enter starts the terminal" waitfor terminal
super d; press -k Down -k Return
check "labwc: the first item of the root menu starts the terminal" waitfor ran alacritty
super d; press -k Down -k Down -k Down -k Return
check "labwc: the third item opens ranger" waitfor ran "alacritty -e ranger"
press -k Print
check "labwc: Print saves a screenshot in ~/Downloads" waitfor shot_saved
finish labwc
if grep -E '\[ERROR\].*(config|xml|theme|action|keybind)' "$HOME/log"; then check "labwc: no config errors in the log" false; fi
press -M logo -M shift -k e -m shift -m logo
check "labwc: Super+Shift+e ends the session" waitfor ended
[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
