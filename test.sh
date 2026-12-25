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
fake xdg-user-dirs-update 'exit 0'
fake pkg_add 'for p; do [ "$p" = "${BADPKG:-}" ] || echo "$p-1.0" >>"$PKGS"; done'
fake pkg_info 'while read -r l; do case "$l" in $2) exit 0 ;; esac; done <"$PKGS"; exit 1'
export PATH="$T/bin:$PATH" PKGS="$T/pkgs"

new() { N=$((N + 1)); HOME="$T/ho me$N"; export HOME; mkdir "$HOME"; : >"$PKGS"; }
inst() { "${SH:-sh}" "$T/re po/install.sh" "$@" >"$T/out" 2>&1; }
# names, modes, links and contents; not the times, or it fails when the minute changes
state() { (cd "$HOME" && ls -laR . | awk '{ $6 = $7 = $8 = ""; print }' && find . -type f -exec cksum {} +) | cksum; }
saved() { cat "$HOME"/.wm-installer-backup-*/"$1" 2>/dev/null; }
check() {	# $1 = description, the rest = a command that must succeed
	what=$1; shift
	if "$@"; then echo "ok    $what"; else echo "FAIL  $what"; FAILS=$((FAILS + 1)); fi
}
rc() { want=$1; shift; inst "$@"; [ $? -eq "$want" ]; }
same() { [ "$1" = "$2" ]; }

new
for wm in cwm i3 fvwm twm cwm; do
	check "install $wm" rc 0 "$wm"
	check "$wm is the choice" same "$(cat "$HOME/.config/wm-installer/wm")" "$wm"
done
before=$(state)
check "second run" rc 0 cwm
check "second run changes nothing" same "$before" "$(state)"
check "it does not look like a simulation" sh -c '! grep -q simulation "$1"' sh "$T/out"

new; echo mine >"$HOME/.cwmrc"; ln -s nowhere "$HOME/.xinitrc"; mkdir "$HOME/.tmux.conf"
before=$(state)
check "dry run" rc 0 -n cwm
check "dry run changes nothing" same "$before" "$(state)"
check "install over existing files" rc 0 cwm
check "the old file is in the backup" same "$(saved .cwmrc)" mine
check "the link is in place" test -L "$HOME/.cwmrc"

new; ln -s "$T/re po/wm/cwm/.cwmrc" "$HOME/.cwmrc"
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

for args in "" dwm amiwm -n "cwm i3" -x ../x11 .; do
	# shellcheck disable=SC2086 # split on purpose
	check "usage error: '$args'" rc 2 $args
done
# upgrade from the time when each WM was at the top of the repo
new; mkdir -p "$HOME/.config/i3"
ln -s "../re po/cwm/.cwmrc" "$HOME/.cwmrc"
ln -s "../../../re po/i3/.config/i3/config" "$HOME/.config/i3/config"
before=$(state)
check "old links: dry run" rc 0 -n cwm
check "old links: dry run changes nothing" same "$before" "$(state)"
check "old links: install" rc 0 cwm
check "old links: this WM's are renewed" test -e "$HOME/.cwmrc"
check "old links: the other WM's are in the backup" test ! -L "$HOME/.config/i3/config"
check "old links: and it can be installed again" rc 0 i3

# links to what the repo no longer has, and links that are not ours
new; mkdir -p "$HOME/.config/alacritty" "$HOME/.local/bin"
ln -s "../../../re po/alacritty/.config/alacritty/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml"
ln -s "../re po/wm/amiwm/.amiwmrc" "$HOME/.amiwmrc"
ln -s "../re po/README.md" "$HOME/.works"; ln -s /nowhere/x "$HOME/.local/bin/other"
before=$(state)
check "stale links: dry run" rc 0 -n fvwm
check "stale links: dry run changes nothing" same "$before" "$(state)"
check "stale links: install" rc 0 fvwm
check "stale links: gone from ~" test ! -L "$HOME/.amiwmrc" -a ! -L "$HOME/.config/alacritty/alacritty.toml"
check "stale links: in the backup" test -L "$(echo "$HOME"/.wm-installer-backup-*/.amiwmrc)"
check "stale links: one that works stays" test -L "$HOME/.works"
check "stale links: one that is not ours stays" test -L "$HOME/.local/bin/other"
before=$(state); check "stale links: once" rc 0 fvwm; check "stale links: not again" same "$before" "$(state)"

# a conflict in the base, after the WM's own files were linked
new; mkdir "$HOME/.config"; echo file >"$HOME/.config/zathura"
check "conflict in the base fails" rc 1 i3
check "conflict in the base leaves no links" same "$(find "$HOME" -type l)" ""

# the same with a setup that works: it stays as it was, choice included
new; inst cwm; echo mine >"$HOME/.twmrc"
mv "$HOME/.config/zathura" "$HOME/moved"; echo file >"$HOME/.config/zathura"
before=$(state)
check "a failed switch fails" rc 1 twm
check "a failed switch changes nothing" same "$before" "$(state)"

new; fake id 'echo 0'; check "root is refused" rc 1 cwm; fake id 'echo 1000'
fake uname 'echo Linux'; check "another system is refused" rc 1 cwm; fake uname 'echo OpenBSD'

# ~/.xinitrc: what it starts
new; inst i3
for c in cwm i3; do fake $c "echo $c >\"\$HOME/ran\""; done
for c in xrdb dunst copyq xidle xsetroot; do fake $c 'exit 0'; done
fake feh 'for a; do :; done; echo "$a" >"$HOME/feh"'
start() { : >"$HOME/ran"; DBUS_SESSION_BUS_ADDRESS=none sh "$HOME/.xinitrc" >/dev/null 2>&1; cat "$HOME/ran"; }
wm="$HOME/.config/wm-installer/wm"
check "xinitrc starts the choice" same "$(start)" i3
echo missing >"$wm"; check "an unknown choice starts cwm" same "$(start)" cwm
mv "$wm" "$wm.off"; check "no choice starts cwm" same "$(start)" cwm
echo 'echo mine >"$HOME/feh"' >"$HOME/.fehbg"; start >/dev/null
check "~/.fehbg wins" same "$(cat "$HOME/feh")" mine

# the start file can call wallpaper(), and names its image
printf '# wallpaper: 03-dunas\nwallpaper\nexec cwm\n' >"$HOME/.config/wm-installer/start/fake.wm"
mv "$HOME/.fehbg" "$HOME/fehbg.off"; echo fake >"$wm"; start >/dev/null
check "the wallpaper of the start file" grep -q 'wallpapers/03-dunas.png' "$HOME/feh"

# every window manager: its description, and one after the other in the same $HOME
new; inst -l; names=$(awk '{ print $1 }' "$T/out" | xargs)
check "-l lists them" same "$names" "cwm fvwm i3 twm"
for n in $names; do
	p="$T/re po/wm/$n"
	start="$p/.config/wm-installer/start/$n.wm"
	field() { sed -n "s/^# $1: *//p" "$start"; }
	check "$n: about" test -n "$(field about)"
	check "$n: start file syntax" sh -n "$start"
	check "$n: docs/$n.md" test -s "$T/re po/docs/$n.md"
	w=$(field wallpaper)
	[ -z "$w" ] || check "$n: wallpaper $w" test -f "$T/re po/x11/.local/share/wm-installer/wallpapers/$w.png"
	check "$n: no paths of another machine" same "$(grep -rIlE '/home/|/usr/share/|/usr/bin/' "$p" 2>/dev/null)" ""
	check "$n: no spaces in file names" same "$(cd "$T/re po" && find "wm/$n" -name '* *' 2>/dev/null)" ""
	: >"$PKGS"
	check "$n: dry run" rc 0 -n "$n"
	check "$n: install" rc 0 "$n"
	check "$n: choice" same "$(cat "$HOME/.config/wm-installer/wm" 2>/dev/null)" "$n"
	# shellcheck disable=SC2046 # a list
	check "$n: packages" sh -c 'for p; do grep -q "^$p-" "$PKGS" || exit 1; done' sh $(field packages)
	before=$(state)
	check "$n: second run" rc 0 "$n"
	check "$n: second run changes nothing" same "$before" "$(state)"
done
check "no file belongs to two packages" same "$(cd "$T/re po" && for d in wm/* x11 dunst copyq gtk tmux cmus mpv zathura; do
	[ -d "$d" ] && (cd "$d" && find . -type f); done | sort | uniq -d)" ""
check "nothing of ours was backed up" same "$(ls -d "$HOME"/.wm-installer-backup-* 2>/dev/null)" ""
check "nothing asks for alacritty" same "$(cd "$T/re po" && grep -rlE "(exec|command|\")[[:space:]]*alacritty" wm x11 install.sh)" ""
check "xterm is Go Mono 8" same "$(sed -n 's/^XTerm\*face[NS][a-z]*:  *//p' "$T/re po/x11/.Xresources" | xargs)" "Go Mono 8"

[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
