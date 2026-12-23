#!/bin/sh
# test.sh - tests install.sh in a temporary $HOME, with fake packages and the real stow
#   sh test.sh          no root, no network; runs on OpenBSD and Linux
#   SH=dash sh test.sh  runs install.sh with another shell
set -u
command -v stow >/dev/null || { echo "stow is missing" >&2; exit 2; }
SRC=$(CDPATH='' cd "$(dirname "$0")" && pwd -P) || exit 2
T=$(mktemp -d "${TMPDIR:-/tmp}/wm-test.XXXXXXXXXX") || exit 2
trap 'rm -rf "$T"' EXIT
trap 'exit 1' HUP INT TERM
unset XDG_CONFIG_HOME
FAILS=0 N=0

# fake commands: nothing outside $T is touched
mkdir "$T/bin" && cp -R "$SRC" "$T/re po" || exit 2
fake() { printf '#!/bin/sh\n%s\n' "$2" >"$T/bin/$1"; chmod +x "$T/bin/$1"; }
fake uname 'echo OpenBSD'
fake id 'echo 1000'
fake doas '"$@"'
fake make 'case "$*" in *x11/amiwm*) echo amiwm-0.22.2 >>"$PKGS" ;; esac'
fake xdg-user-dirs-update 'exit 0'
fake pkg_add 'for p; do [ "$p" = "${BADPKG:-}" ] || echo "$p-1.0" >>"$PKGS"; done'
fake pkg_info 'while read -r l; do case "$l" in $2) exit 0 ;; esac; done <"$PKGS"; exit 1'
export PATH="$T/bin:$PATH" PKGS="$T/pkgs" PORTSDIR="$T/ports"
mkdir -p "$PORTSDIR/x11/amiwm"

new() { N=$((N + 1)); HOME="$T/ho me$N"; export HOME; mkdir "$HOME"; : >"$PKGS"; }
inst() { "${SH:-sh}" "$T/re po/install.sh" "$@" >"$T/out" 2>&1; }
state() { (cd "$HOME" && ls -laR . && find . -type f -exec cksum {} +) | cksum; }
saved() { cat "$HOME"/.wm-installer-backup-*/"$1" 2>/dev/null; }
check() {	# $1 = description, the rest = a command that must succeed
	what=$1; shift
	if "$@"; then echo "ok    $what"; else echo "FAIL  $what"; FAILS=$((FAILS + 1)); fi
}
rc() { want=$1; shift; inst "$@"; [ $? -eq "$want" ]; }
same() { [ "$1" = "$2" ]; }

new
for wm in cwm i3 dwm amiwm cwm; do
	check "install $wm" rc 0 "$wm"
	check "$wm is the choice" same "$(cat "$HOME/.config/wm-installer/wm")" "$wm"
done
before=$(state)
check "second run" rc 0 cwm
check "second run changes nothing" same "$before" "$(state)"

new; echo mine >"$HOME/.cwmrc"; ln -s nowhere "$HOME/.xinitrc"; mkdir "$HOME/.tmux.conf"
before=$(state)
check "dry run" rc 0 -n cwm
check "dry run changes nothing" same "$before" "$(state)"
check "install over existing files" rc 0 cwm
check "the old file is in the backup" same "$(saved .cwmrc)" mine
check "the link is in place" test -L "$HOME/.cwmrc"

new; ln -s "$T/re po/cwm/.cwmrc" "$HOME/.cwmrc"
check "absolute link into the repo" rc 0 cwm

new; mkdir "$HOME/.config"; echo file >"$HOME/.config/mpv"; echo mine >"$HOME/.cwmrc"
check "dry run reports a conflict" rc 1 -n cwm
check "conflict fails" rc 1 cwm
check "conflict puts the file back" same "$(cat "$HOME/.cwmrc")" mine
check "conflict leaves no links" same "$(find "$HOME" -type l)" ""

new; BADPKG=firefox; export BADPKG
check "a missing package fails" rc 1 cwm
check "and is named" grep -q 'not installed: firefox' "$T/out"
unset BADPKG

new; rmdir "$PORTSDIR/x11/amiwm"
check "amiwm without a ports tree fails" rc 1 amiwm
check "and says where to get one" grep -q 'faq/ports' "$T/out"
check "but the dotfiles are applied" test -L "$HOME/.amiwmrc"
mkdir "$PORTSDIR/x11/amiwm"
check "amiwm from ports" rc 0 amiwm
check "second run does not build again" rc 0 amiwm
check "only one build" same "$(grep -c amiwm "$PKGS")" 1

for args in "" xfce -n "cwm i3"; do
	# shellcheck disable=SC2086 # split on purpose
	check "usage error: '$args'" rc 2 $args
done
[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
