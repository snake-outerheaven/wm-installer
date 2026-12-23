# ratpoison menu in dmenu (Super+m)
case $(printf '%s\n' Terminal Firefox Files Music Lock "End session" |
	dmenu -p menu -fn "Go Mono:size=11" -nb "#282828" -nf "#ebdbb2" -sb "#d79921" -sf "#282828") in
Terminal)      exec alacritty ;;
Firefox)       exec firefox ;;
Files)         exec alacritty -e ranger ;;
Music)         exec alacritty -e cmus ;;
Lock)          exec /usr/local/bin/i3lock -c 282828 ;;
"End session") exec ratpoison -c quit ;;
esac
