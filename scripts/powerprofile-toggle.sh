#!/bin/bash
current=$(powerprofilesctl get 2>/dev/null)
case "$current" in
    power-saver)  powerprofilesctl set balanced    ;;
    balanced)     powerprofilesctl set performance ;;
    performance)  powerprofilesctl set power-saver ;;
    *)            powerprofilesctl set power-saver ;;
esac
