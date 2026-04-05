#!/bin/bash
CMD="${1:-status}"
is_running() { pgrep -x hypridle > /dev/null 2>&1; }
case "$CMD" in
    status)
        if is_running; then
            printf '{"text":"󰒲","class":"active"}\n'
        else
            printf '{"text":"󰒳","class":"inhibited"}\n'
        fi ;;
    toggle)
        if is_running; then pkill -x hypridle
        else hypridle & disown; fi ;;
esac
