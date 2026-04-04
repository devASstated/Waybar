#!/bin/bash
state=$(nmcli -t -f WIFI radio 2>/dev/null | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')
if [ "$state" = "enabled" ]; then
    nmcli radio wifi off
else
    nmcli radio wifi on
fi
