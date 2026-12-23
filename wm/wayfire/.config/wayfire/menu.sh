#!/bin/sh
# Super+d: the menu, drawn by wmenu
pick=$(printf '%s\n' Terminal Firefox Files Music Run Lock Quit |
	wmenu -i -p menu -f "Go Mono 11" -N 282828 -n ebdbb2 -M d79921 -m 282828 -S d79921 -s 282828) || exit 0
case $pick in
Terminal) exec alacritty ;;
Firefox) exec firefox ;;
Files) exec alacritty -e ranger ;;
Music) exec alacritty -e cmus ;;
Run) exec wmenu-run -f "Go Mono 11" -N 282828 -n ebdbb2 -S d79921 -s 282828 ;;
Lock) exec /usr/local/bin/swaylock -f -c 282828 ;;
Quit) exec pkill -x -U "$(id -u)" wayfire ;;
esac
