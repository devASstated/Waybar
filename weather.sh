#!/bin/bash
# ─────────────────────────────────────────────────────────
#  weather.sh  —  wttr.in one-line forecast for waybar
#
#  Format: weather-icon  temperature  short-description
#  Update interval is set in config.jsonc (default: 1800s)
#
#  To use a specific city instead of auto-detection, change
#  the URL below, e.g.:  wttr.in/Chennai?format=...
# ─────────────────────────────────────────────────────────

LOCATION=""   # leave empty for auto-detect by IP, or set e.g. "Chennai"
TIMEOUT=6

if [ -n "$LOCATION" ]; then
    URL="https://wttr.in/${LOCATION}?format=%c+%t+%C"
else
    URL="https://wttr.in/?format=%c+%t+%C"
fi

result=$(curl -sf --max-time "$TIMEOUT" "$URL" 2>/dev/null)

if [ $? -ne 0 ] || [ -z "$result" ]; then
    echo "󰖐  N/A"
else
    # Trim trailing whitespace and print
    echo "$result" | sed 's/[[:space:]]*$//'
fi
