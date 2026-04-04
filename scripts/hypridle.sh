#!/bin/bash
# hypridle.sh — toggle/status for waybar
# Usage: hypridle.sh status | hypridle.sh toggle

CMD="${1:-status}"

is_running() {
    pgrep -x hypridle > /dev/null 2>&1
}

case "$CMD" in
    status)
        if is_running; then
            printf '{"text":"%s","class":"active","tooltip":"Auto-lock: ON"}\n' "󰒲"
        else
            printf '{"text":"%s","class":"inhibited","tooltip":"Auto-lock: OFF"}\n' "󰒳"
        fi
        ;;
    toggle)
        if is_running; then
            pkill -x hypridle
        else
            hypridle &
            disown
        fi
        ;;
esac
