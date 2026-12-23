#!/bin/sh
# panel: xmonad state (the _XMONAD_LOG property), date and time on lemonbar
{
	xprop -root -spy _XMONAD_LOG &
	while echo tick; do sleep 5; done 2>/dev/null
} | {
	state=
	# no -r: it removes the backslashes that xprop adds before quotes
	# shellcheck disable=SC2162
	while read line; do
		case $line in
		_XMONAD_LOG*'= "'*) state=${line#*= \"}; state=${state%\"} ;;
		esac
		printf '%%{l}%s%%{r}%%{F#83a598}%s%%{F-}  %%{B#3c3836 F#fabd2f}  %s  %%{B- F-}\n' \
		    "$state" "$(date +%d/%m/%Y)" "$(date +%H:%M)" || break
	done
} 2>/dev/null | lemonbar -g x30+0+0 -B '#282828' -F '#ebdbb2' \
	-f '-misc-fixed-bold-r-normal--15-140-75-75-c-90-iso10646-1'
