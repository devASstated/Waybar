#!/bin/bash
state=$(nmcli -t -f WIFI radio 2>/dev/null | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')
case "$state" in
    enabled)  nmcli radio wifi off ;;
    disabled) nmcli radio wifi on  ;;
    *)
        blocked=$(rfkill list wifi 2>/dev/null | grep -c 'Soft blocked: yes')
        [ "$blocked" -gt 0 ] && rfkill unblock wifi || rfkill block wifi ;;
esac
