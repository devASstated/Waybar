#!/bin/bash
# powerprofile-toggle.sh — cycle performance → balanced → power-saver
# Requires: power-profiles-daemon

current=$(powerprofilesctl get 2>/dev/null)

case "$current" in
    performance)  powerprofilesctl set balanced    ;;
    balanced)     powerprofilesctl set power-saver ;;
    power-saver)  powerprofilesctl set performance ;;
    *)            powerprofilesctl set balanced    ;;
esac
