#!/bin/sh
# pipe menu: system information
item() { printf '<item label="%s"/>\n' "$(printf %s "$1" | sed 's/&/+/g;s/[<>"]//g;s/_/__/g')"; }
echo '<openbox_pipe_menu>'
item "System: $(uname -sr | cut -c1-24)"
item "Machine: $(uname -m)"
item "Up $(uptime | sed 's/.*up *//;s/,.*//')"
item "Disk /: $(df -h / | awk 'NR==2 { print $3 " of " $2 }')"
item "Date: $(date '+%Y-%m-%d %H:%M')"
if command -v apm >/dev/null; then
	b=$(apm -l 2>/dev/null)
	[ "$(apm -b 2>/dev/null)" = 4 ] || item "Battery: $b%"
fi
echo '</openbox_pipe_menu>'
