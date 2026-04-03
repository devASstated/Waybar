#!/bin/bash
# ─────────────────────────────────────────────────────────
#  uptime.sh  —  formatted uptime for waybar
#  Output example:  󰄉  3h 42m
# ─────────────────────────────────────────────────────────

raw=$(uptime -p 2>/dev/null)

if [ -z "$raw" ]; then
    echo "󰄉  --"
    exit 0
fi

# Strip "up " prefix and abbreviate units
formatted=$(echo "$raw" \
    | sed 's/^up //' \
    | sed 's/ days\?/d/g' \
    | sed 's/ hours\?/h/g' \
    | sed 's/ minutes\?/m/g' \
    | sed 's/, / /g')

echo "󰄉  $formatted"
