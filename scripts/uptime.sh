#!/bin/bash
raw=$(uptime -p 2>/dev/null)
[ -z "$raw" ] && echo "󰔛 --" && exit 0
formatted=$(echo "$raw" | sed 's/^up //' | sed 's/ days\?/d/g' | sed 's/ hours\?/h/g' | sed 's/ minutes\?/m/g' | sed 's/, / /g')
echo "󰔛 $formatted"
