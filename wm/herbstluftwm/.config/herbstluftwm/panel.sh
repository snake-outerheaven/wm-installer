#!/bin/sh
# panel: tags, window title, date and time on lemonbar
tab=$(printf '\t')
{
	herbstclient --idle &
	while echo tick; do sleep 5; done 2>/dev/null
} | {
	title=
	while IFS="$tab" read -r ev _ rest; do
		case $ev in
		reload) break ;;	# autostart starts a new panel
		focus_changed|window_title_changed)
			title=$(printf '%s' "$rest" | tr -d '%') ;;	# % is lemonbar markup
		esac
		tags=$(herbstclient tag_status) || break
		printf '%%{l}'
		for t in $tags; do
			n=${t#?}
			case $t in
			'#'*) printf '%%{B#d79921 F#282828}  %s  %%{B- F-}' "$n" ;;
			:*)   printf '%%{F#fabd2f}  %s  %%{F-}' "$n" ;;
			*)    printf '%%{F#665c54}  %s  %%{F-}' "$n" ;;
			esac
		done
		printf '%%{c}%%{F#a89984}%s%%{F-}' "$title"
		printf '%%{r}%%{F#83a598}%s%%{F-}  %%{B#3c3836 F#fabd2f}  %s  %%{B- F-}\n' \
			"$(date +%d/%m/%Y)" "$(date +%H:%M)"
	done
} | lemonbar -g x30+0+0 -B '#282828' -F '#ebdbb2' \
	-f '-misc-fixed-bold-r-normal--15-140-75-75-c-90-iso10646-1'
