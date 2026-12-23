#!/bin/sh
# loads settings.ini into dconf once; remove the marker file to load it again
dir=${XDG_CONFIG_HOME:-$HOME/.config}/gnome
[ -e "$dir/loaded" ] && exit 0
command -v dconf >/dev/null || exit 0
[ -e "$dir/before-wm-installer.dconf" ] ||
	dconf dump / >"$dir/before-wm-installer.dconf"	# yours: dconf load / < it
sed "s|@HOME@|$HOME|g" "$dir/settings.ini" | dconf load / && : >"$dir/loaded"
