#!/bin/sh
# menu at the bottom of the screen (dmenu)
c=$(printf 'terminal\nfirefox\nfiles\nmusic\nlock\nend session\n' | dmenu -b -p ' menu ' \
	-fn 'Go Mono:size=12' -nb '#282828' -nf '#ebdbb2' -sb '#d79921' -sf '#282828')
case $c in
terminal) exec alacritty ;;
firefox) exec firefox ;;
files) exec alacritty -e ranger ;;
music) exec alacritty -e cmus ;;
lock) exec /usr/local/bin/i3lock -c 282828 ;;
'end session') exec bspc quit ;;
esac
