#!/bin/sh
# sh tests/wayfire.sh   wayfire (test-session.sh skips Wayland). It needs a GPU (/dev/dri):
# without one only the menu and the plugin names are checked. Needs stow.
set -u
SRC=$(CDPATH='' cd "$(dirname "$0")/.." && pwd -P) || exit 2
FAILS=0
# shellcheck disable=SC1091 # the functions
LIB=1 . "$SRC/tests/sway.sh"
command -v stow >/dev/null || { echo "skip  wayfire: stow is not installed"; exit 0; }
setup wayfire
# the menu, with a wmenu that picks one line
pick() {
	printf '#!/bin/sh\ncat >/dev/null; echo %s\n' "$1" >"$T/bin/wmenu"; chmod +x "$T/bin/wmenu"
	: >"$HOME/terminal"; sh "$HOME/.config/wayfire/menu.sh"
}
for x in "Terminal=alacritty" "Files=alacritty -e ranger" "Music=alacritty -e cmus"; do
	pick "${x%%=*}"
	check "wayfire: menu ${x%%=*}" ran "${x#*=}"
done
for d in /usr/local/lib/wayfire /usr/lib/x86_64-linux-gnu/wayfire /usr/lib/wayfire; do
	[ -d "$d" ] || continue
	# shellcheck disable=SC2013 # words
	for p in $(sed -n 's/^plugins = //p' "$HOME/.config/wayfire/wayfire.ini"); do
		check "wayfire: plugin $p exists" test -f "$d/lib$p.so"
	done
	break
done
if command -v wayfire >/dev/null && command -v wtype >/dev/null && ls /dev/dri/card* >/dev/null 2>&1; then
	start wayfire
	press -M logo -k Return -m logo
	check "wayfire: Super+Enter starts the terminal" waitfor terminal
	finish wayfire
	press -M logo -M shift -k e -m shift -m logo
	check "wayfire: Super+Shift+e ends the session" waitfor ended
else
	echo "skip  wayfire session (needs wayfire, wtype and /dev/dri)"
fi
[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
