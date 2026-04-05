#!/bin/bash
# calendar-popup.sh — navigable calendar popup via rofi
# Left / Right arrow keys = prev / next month. Escape to close.
# Deps: rofi, python3

OFFSET=${1:-0}

CAL=$(python3 ~/.config/waybar/scripts/cal_render.py "$OFFSET")

echo "$CAL" | rofi \
    -dmenu \
    -markup-rows \
    -no-custom \
    -i \
    -p "" \
    -theme ~/.config/waybar/calendar.rasi \
    -kb-custom-1 "Left" \
    -kb-custom-2 "Right" \
    2>/dev/null

EXIT=$?
case $EXIT in
    10) exec "$0" $((OFFSET - 1)) ;;
    11) exec "$0" $((OFFSET + 1)) ;;
esac
