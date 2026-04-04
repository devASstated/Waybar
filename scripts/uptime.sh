#!/bin/bash
# uptime.sh — formatted uptime for waybar

raw=$(uptime -p 2>/dev/null)
if [ -z "$raw" ]; then
    echo "󰔛  --"
    exit 0
fi

formatted=$(echo "$raw" \
    | sed 's/^up //'\
    | sed 's/ days\?/d/g' \
    | sed 's/ hours\?/h/g' \
    | sed 's/ minutes\?/m/g' \
    | sed 's/, / /g')

echo "󰔛  $formatted"
