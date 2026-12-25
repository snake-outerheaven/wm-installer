#!/bin/sh
# install.sh - installs an OpenBSD desktop: one window manager on a shared base
#
#   sh install.sh -l        list what there is
#   sh install.sh cwm       install what is missing and apply everything, with cwm
#   sh install.sh -n cwm    only show what it would do (nothing changes)
#
# Each one is a folder in wm/ that describes itself in .config/wm-installer/start/NAME.wm:
# comment lines (about, packages, wallpaper, note) and the commands that start it.
#
# The choice is written to ~/.config/wm-installer/wm and ~/.xinitrc runs it.
# Run it again with the other name to switch; the others' files stay linked (harmless).
#
# Scope: packages (doas pkg_add) and files in your $HOME.
# It does not touch /etc, doas.conf, services, network or firmware: those are yours.

set -u

usage() { printf 'usage: sh install.sh -l | [-n] NAME   (-l lists the names)\n' >&2; exit 2; }

DRYRUN=0
if [ "${1:-}" = -n ]; then
	DRYRUN=1
	shift
fi
[ $# -eq 1 ] || usage

# -P: physical path, the same one readlink -f returns further down
REPO=$(CDPATH='' cd "$(dirname "$0")" && pwd -P) || exit 1

# the value of a "# key: value" line of a start file
field() { sed -n "s/^# $1: *//p" "$2"; }

if [ "$1" = -l ]; then
	for f in "$REPO"/wm/*/.config/wm-installer/start/*; do
		n=${f##*/}
		printf '%-6s %s\n' "${n%.wm}" "$(field about "$f")"
	done
	exit 0
fi

WM=$1
case "$WM" in ''|-*|.*|*/*) usage ;; esac
START="$REPO/wm/$WM/.config/wm-installer/start/$WM.wm"
[ -f "$START" ] || usage

BACKUP="$HOME/.wm-installer-backup-$(date +%Y%m%d-%H%M%S)"
WMFILE="${XDG_CONFIG_HOME:-$HOME/.config}/wm-installer/wm"

msg()  { printf '==> %s\n' "$*"; }
warn() { printf '!!  %s\n' "$*" >&2; }
run() {
	if [ "$DRYRUN" -eq 1 ]; then
		printf '    [dry run] %s\n' "$*"
	else
		"$@"
	fi
}

# ---------------------------------------------------------------------------
# 1. checks
# ---------------------------------------------------------------------------
checks() {
	[ "$(uname -s)" = OpenBSD ] || { warn "this installer is for OpenBSD only"; exit 1; }
	[ "$(id -u)" -ne 0 ] || { warn "run it as your user, not as root"; exit 1; }
	command -v doas >/dev/null || { warn "doas is missing: set up /etc/doas.conf"; exit 1; }
}

# ---------------------------------------------------------------------------
# 2. packages: one program per job (names checked on openports.pl)
#    cwm, fvwm, twm, xterm, xidle, xsetroot, xprop, xbacklight and sndioctl are already in base
# ---------------------------------------------------------------------------
P_SESSION="stow git dbus dunst libnotify copyq xclip i3lock scrot feh xdg-utils xdg-user-dirs"
P_FONTS="go-fonts noto-fonts noto-cjk noto-emoji"
P_THEME="gnome-themes-extra papirus-icon-theme"
P_APPS="firefox ranger cmus htop mpv zathura zathura-pdf-mupdf libreoffice"
P_EXTRAS="vim fastfetch curl lsblk"
P_WM=$(field packages "$START")

FAILED=""

# pkg_info -e pattern for a pkg_add name: "name" becomes "name-*" and
# "name--flavor" becomes "name-*-flavor" (e.g. vim--no_x11 -> vim-*-no_x11)
pattern() {
	case "$1" in
	*--?*)	echo "${1%%--*}-*-${1#*--}" ;;
	*)	echo "$1-*" ;;
	esac
}

packages() {
	missing=""
	for p in $P_WM $P_SESSION $P_FONTS $P_THEME $P_APPS $P_EXTRAS; do
		pkg_info -e "$(pattern "$p")" >/dev/null 2>&1 || missing="$missing $p"
	done
	if [ -z "$missing" ]; then
		msg "packages: all installed"
		return
	fi
	msg "packages to install:$missing"
	# pkg_add goes on with the others if one fails; we check afterwards what was left out
	# shellcheck disable=SC2086 # $missing must become several arguments
	run doas pkg_add $missing || true
	[ "$DRYRUN" -eq 1 ] && return
	for p in $missing; do
		pkg_info -e "$(pattern "$p")" >/dev/null 2>&1 || FAILED="$FAILED $p"
	done
}

# ---------------------------------------------------------------------------
# 3. dotfiles: each folder is a stow package: the shared base at the top of the repo, and
#    one per window manager in wm/
#    --no-folding: only files become links; folders stay real in $HOME,
#    so what programs write (history, cache) does not end up inside the repo
# ---------------------------------------------------------------------------
BASE="x11 dunst copyq gtk tmux cmus mpv zathura"
MOVED=0
MOVEDLIST=""	# files moved to the backup, to undo if stow fails

files() { (cd "$1" && find . -type f | sed 's|^\./||'); }

# moves ~/$1 to the backup
away() {
	msg "backup: ~/$1"
	run mkdir -p "$BACKUP/$(dirname "$1")" && run mv "$HOME/$1" "$BACKUP/$1" || return
	MOVED=$((MOVED + 1))
	MOVEDLIST="$MOVEDLIST $1"
}

# links to files that the repo no longer has (it once had many more window managers) point
# nowhere: they go to the backup too
stale() {
	while IFS= read -r f; do
		[ -L "$HOME/$f" ] && [ ! -e "$HOME/$f" ] || continue
		case "$(readlink "$HOME/$f")" in
		*/"${REPO##*/}"/*|"${REPO##*/}"/*) away "$f" ;;
		esac
	done <<-EOF
	$(cd "$HOME" && find .[!.]* \( -name .cache -o -name .mozilla -o -name '.wm-installer-backup-*' \) -prune -o -type l -print 2>/dev/null)
	EOF
}

# a file of yours where a link should go is moved to the backup; nothing is deleted
aside() {	# $1 = the package's folder
	for f in $(files "$1"); do
		target="$HOME/$f"
		# already a link to the repo (even through a folder, from an old version): leave it
		# (an absolute link is not: stow refuses those, so it goes to the backup)
		if [ "$(readlink -f "$target" 2>/dev/null)" = "$1/$f" ]; then
			case "$(readlink "$target")" in /*) ;; *) continue ;; esac
		fi
		if [ -e "$target" ] || [ -L "$target" ]; then
			away "$f"
		fi
	done
}

# stow checks every package of a call before it changes anything, but these are two calls:
# the base is checked first, so a conflict there leaves $HOME as it was
# shellcheck disable=SC2086 # the lists are lists
link() {	# $@ = more options for stow
	out=$(stow -n "$@" --no-folding -d "$REPO" -t "$HOME" $BASE 2>&1) || { echo "$out" >&2; return 1; }
	stow "$@" --no-folding -d "$REPO/wm" -t "$HOME" $WM || return 1
	[ "$DRYRUN" -eq 1 ] || stow --no-folding -d "$REPO" -t "$HOME" $BASE
}

dotfiles() {
	command -v stow >/dev/null || {
		[ "$DRYRUN" -eq 1 ] && { msg "dotfiles: stow will be installed first"; return; }
		warn "stow is missing: the dotfiles were not applied"; FAILED="$FAILED (dotfiles)"; return
	}
	stale
	for d in $BASE; do aside "$REPO/$d"; done
	aside "$REPO/wm/$WM"
	msg "dotfiles: $WM $BASE"
	if [ "$DRYRUN" -eq 1 ]; then
		set -- -n	# what would be in the backup by then is not a conflict
		for f in $MOVEDLIST; do set -- "$@" "--ignore=$f"; done
		link "$@" || { warn "stow would refuse: see above"; FAILED="$FAILED (dotfiles)"; }
	elif ! link; then
		warn "stow failed: putting your files back"
		for f in $MOVEDLIST; do
			mv -f "$BACKUP/$f" "$HOME/$f"
		done
		find "$BACKUP" -type d -empty -delete 2>/dev/null
		MOVED=0
		FAILED="$FAILED (dotfiles)"
	fi
}

# ---------------------------------------------------------------------------
# 4. window manager choice: ~/.xinitrc reads this file
# ---------------------------------------------------------------------------
choice() {
	case "$FAILED" in *"(dotfiles)"*) warn "the window manager choice stays as it was"; return ;; esac
	msg "window manager: $WM (in ${WMFILE#"$HOME"/})"
	[ "$DRYRUN" -eq 1 ] && { printf '    [dry run] echo %s > %s\n' "$WM" "$WMFILE"; return; }
	if ! { mkdir -p "$(dirname "$WMFILE")" && echo "$WM" > "$WMFILE"; }; then
		warn "could not write $WMFILE: the session will start cwm"; FAILED="$FAILED (wm choice)"
	fi
}

# ---------------------------------------------------------------------------
# 5. user folders (Documents, Downloads, Pictures...) in the $LANG language
#    xdg-user-dirs-update creates the missing ones and writes
#    ~/.config/user-dirs.dirs; folders that already exist are left alone
# ---------------------------------------------------------------------------
folders() {
	if ! command -v xdg-user-dirs-update >/dev/null; then
		[ "$DRYRUN" -eq 1 ] && { msg "folders: xdg-user-dirs will be installed first"; return; }
		warn "xdg-user-dirs is missing: the user folders were not created"
		FAILED="$FAILED (folders)"
		return
	fi
	msg "user folders: xdg-user-dirs-update"
	run xdg-user-dirs-update || { warn "xdg-user-dirs-update failed"; FAILED="$FAILED (folders)"; }
}

# ---------------------------------------------------------------------------
# summary
# ---------------------------------------------------------------------------
summary() {
	if [ "$MOVED" -gt 0 ] && [ "$DRYRUN" -eq 0 ]; then
		msg "your old files are in $BACKUP"
	fi
	if [ "$DRYRUN" -eq 1 ]; then
		msg "dry run: nothing was changed"
	fi
	NOTE=$(field note "$START")
	[ -z "$NOTE" ] || msg "$WM: $NOTE (docs/$WM.md)"
	if [ -n "$FAILED" ]; then
		warn "not installed:$FAILED (run it again or install by hand)"
		exit 1
	fi
	exit 0
}

checks
packages
dotfiles
choice
folders
summary
