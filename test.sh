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
fake make 'echo "${2##*/}-1.0" >>"$PKGS"'
fake xdg-user-dirs-update 'exit 0'
fake pkg_add 'for p; do [ "$p" = "${BADPKG:-}" ] || echo "$p-1.0" >>"$PKGS"; done'
fake pkg_info 'while read -r l; do case "$l" in $2) exit 0 ;; esac; done <"$PKGS"; exit 1'
export PATH="$T/bin:$PATH" PKGS="$T/pkgs" PORTSDIR="$T/ports"
mkdir -p "$PORTSDIR/x11/amiwm"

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
for wm in cwm i3 amiwm cwm; do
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

new; rmdir "$PORTSDIR/x11/amiwm"
check "amiwm without a ports tree fails" rc 1 amiwm
check "and says where to get one" grep -q 'faq/ports' "$T/out"
check "but the dotfiles are applied" test -L "$HOME/.amiwmrc"
mkdir "$PORTSDIR/x11/amiwm"
check "amiwm from ports" rc 0 amiwm
check "second run does not build again" rc 0 amiwm
check "only one build" same "$(grep -c amiwm "$PKGS")" 1

for args in "" dwm -n "cwm i3" -x ../x11 .; do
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
check "old links: the other WM's too" test -e "$HOME/.config/i3/config"

# a conflict in the base, after the WM's own files were linked
new; mkdir "$HOME/.config"; echo file >"$HOME/.config/zathura"
check "conflict in the base fails" rc 1 i3
check "conflict in the base leaves no links" same "$(find "$HOME" -type l)" ""

# the same with a setup that works: it stays as it was, choice included
new; inst amiwm; echo mine >"$HOME/.local/bin/wm2-menu"
mv "$HOME/.config/zathura" "$HOME/moved"; echo file >"$HOME/.config/zathura"
before=$(state)
check "a failed switch fails" rc 1 wm2
check "a failed switch changes nothing" same "$before" "$(state)"

# seeds: yours stay, a dry run writes none, a failed one leaves nothing, any character in $HOME
new; mkdir -p "$HOME/.icewm"; echo mine >"$HOME/.icewm/theme"
check "a seed" rc 0 icewm
check "does not touch your file" same "$(cat "$HOME/.icewm/theme")" mine
new; before=$(state); inst -n afterstep
check "a dry run writes no seed" same "$before" "$(state)"
fake sed 'case "$*" in *@HOME@*) exit 1 ;; esac; PATH=${PATH#*:} exec sed "$@"'
check "a seed that cannot be written fails" rc 1 afterstep
check "and is not there" test ! -e "$HOME/.afterstep/non-configurable/0_background"
mv "$T/bin/sed" "$T/sed-off"
HOME="$HOME/a&b|c"; mkdir "$HOME"
check "odd characters in \$HOME" rc 0 afterstep
check "are kept in the seeds" grep -qF "\"$HOME/" "$HOME/.afterstep/non-configurable/0_background"

new; fake id 'echo 0'; check "root is refused" rc 1 cwm; fake id 'echo 1000'
fake uname 'echo Linux'; check "another system is refused" rc 1 cwm; fake uname 'echo OpenBSD'
fake make 'exit 1'; check "a port that does not build fails" rc 1 amiwm
fake make 'echo "${2##*/}-1.0" >>"$PKGS"'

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

# a desktop's start file runs before the rest of ~/.xinitrc, but can use wallpaper()
new; inst cwm
fake feh 'for a; do :; done; echo "$a" >"$HOME/feh"'
fake xrdb 'exit 0'
s="$HOME/.config/wm-installer/start"; echo fake >"$HOME/.config/wm-installer/wm"
printf '# wallpaper: 03-dunas\nwallpaper\necho de >"$HOME/ran"\nexit 0\n' >"$s/fake.de"
sh "$HOME/.xinitrc" >/dev/null 2>&1
check "a desktop starts from its .de file" same "$(cat "$HOME/ran" 2>/dev/null)" de
check "a desktop can set its wallpaper" grep -q 'wallpapers/03-dunas.png' "$HOME/feh"

# every window manager and desktop: its description, and one after the other in the same $HOME
new; inst -l; names=$(awk '{ print $1 ":" $2 }' "$T/out")
check "-l lists them" test -n "$names"
for x in $names; do
	n=${x%:*} kind=${x#*:} p="$T/re po/wm/${x%:*}" s="$T/re po/seed/${x%:*}"
	start="$p/.config/wm-installer/start/$n.$kind"
	field() { sed -n "s/^# $1: *//p" "$start"; }
	case "$kind" in wm|de|wayland) ;; *) check "$n: the kind is wm, de or wayland" false ;; esac
	check "$n: about" test -n "$(field about)"
	check "$n: start file syntax" sh -n "$start"
	check "$n: docs/$n.md" test -s "$T/re po/docs/$n.md"
	w=$(field wallpaper)
	[ -z "$w" ] || check "$n: wallpaper $w" test -f "$T/re po/x11/.local/share/wm-installer/wallpapers/$w.png"
	check "$n: no paths of another machine" same "$(grep -rIlE '/home/|/usr/share/|/usr/bin/' "$p" "$s" 2>/dev/null)" ""
	check "$n: no spaces in file names" same "$(cd "$T/re po" && find "wm/$n" "seed/$n" -name '* *' 2>/dev/null)" ""
	: >"$PKGS"; [ -z "$(field ports)" ] || mkdir -p "$PORTSDIR/$(field ports)"
	last=$(cat "$HOME/.config/wm-installer/wm" 2>/dev/null)
	check "$n: dry run" rc 0 -n "$n"
	check "$n: install" rc 0 "$n"
	[ "$kind" = wayland ] || last=$n
	check "$n: choice" same "$(cat "$HOME/.config/wm-installer/wm" 2>/dev/null)" "$last"
	# shellcheck disable=SC2046 # a list
	check "$n: packages" sh -c 'for p; do grep -q "^$p-" "$PKGS" || exit 1; done' sh $(field packages)
	before=$(state)
	check "$n: second run" rc 0 "$n"
	check "$n: second run changes nothing" same "$before" "$(state)"
done
check "no file belongs to two packages" same "$(cd "$T/re po" && for d in wm/* seed/* x11 alacritty dunst copyq gtk tmux cmus mpv zathura; do
	[ -d "$d" ] && (cd "$d" && find . -type f); done | sort | uniq -d)" ""
check "nothing of ours was backed up" same "$(ls -d "$HOME"/.wm-installer-backup-* 2>/dev/null)" ""
check "the settings have no @HOME@ left" same "$(grep -rl '@HOME@' "$HOME"/.[a-z]* 2>/dev/null | grep -v wm-installer)" ""

[ "$FAILS" -eq 0 ] || { echo "$FAILS failed" >&2; exit 1; }
