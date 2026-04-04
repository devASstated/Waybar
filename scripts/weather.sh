#!/bin/bash
LOCATION=""
TIMEOUT=6
[ -n "$LOCATION" ] && URL="https://wttr.in/${LOCATION}?format=%c+%t+%C" || URL="https://wttr.in/?format=%c+%t+%C"
result=$(curl -sf --max-time "$TIMEOUT" "$URL" 2>/dev/null)
[ $? -ne 0 ] || [ -z "$result" ] && echo "󰖙 N/A" && exit 0
echo "$result" | sed 's/[[:space:]]*$//'
