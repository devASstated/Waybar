#!/bin/bash
# bt-toggle.sh — toggle bluetooth radio
state=$(rfkill list bluetooth | grep 'Soft blocked: yes')
if [ -n "$state" ]; then
    rfkill unblock bluetooth
else
    rfkill block bluetooth
fi
