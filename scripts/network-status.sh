#!/bin/bash
# network-status.sh — custom network module for waybar
# Outputs JSON so CSS class works for styling

wifi_state=$(nmcli -t -f WIFI radio 2>/dev/null | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')

# Check for ethernet first
eth_device=$(nmcli -t -f DEVICE,TYPE,STATE dev 2>/dev/null | grep ':ethernet:connected' | cut -d: -f1 | head -1)
if [ -n "$eth_device" ]; then
    printf '{"text":"󰈀 ETH","class":"ethernet"}\n'
    exit 0
fi

# Wifi off
if [ "$wifi_state" = "disabled" ]; then
    printf '{"text":"󰤭 OFF","class":"disabled"}\n'
    exit 0
fi

# Wifi on — get SSID and signal
info=$(nmcli -t -f ACTIVE,SSID,SIGNAL dev wifi 2>/dev/null | grep '^yes' | head -1)
if [ -n "$info" ]; then
    ssid=$(echo "$info" | cut -d: -f2)
    signal=$(echo "$info" | cut -d: -f3)
    printf '{"text":"󰤨 %s %s%%","class":"wifi"}\n' "$ssid" "$signal"
else
    printf '{"text":"󰤭 OFF","class":"disconnected"}\n'
fi
