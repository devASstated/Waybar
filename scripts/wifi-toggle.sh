#!/bin/bash
# wifi-toggle.sh
# Uses nmcli -t (terse, no trailing spaces) and -f WIFI (only wifi field)
# Works regardless of what format the network module is currently showing

state=$(nmcli -t -f WIFI radio 2>/dev/null | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')

case "$state" in
    enabled)
        nmcli radio wifi off
        ;;
    disabled)
        nmcli radio wifi on
        ;;
    *)
        # Fallback: try rfkill
        blocked=$(rfkill list wifi 2>/dev/null | grep -c "Soft blocked: yes")
        if [ "$blocked" -gt 0 ]; then
            rfkill unblock wifi
        else
            rfkill block wifi
        fi
        ;;
esac
