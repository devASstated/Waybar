#!/bin/bash
# powerprofile.sh — JSON output for waybar (enables CSS class per state)
# Requires: power-profiles-daemon  (pacman -S power-profiles-daemon)

get_ppd() { powerprofilesctl get 2>/dev/null; }
get_governor() { cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null; }

profile=$(get_ppd)
if [ -z "$profile" ]; then
    gov=$(get_governor)
    case "$gov" in
        performance) profile="performance" ;;
        powersave)   profile="power-saver"  ;;
        *)           profile="$gov"          ;;
    esac
fi

case "$profile" in
    performance)  text="󰐋  PERF" ; class="performance" ;;
    balanced)     text="󰖜  BAL"  ; class="balanced"    ;;
    power-saver)  text="󰌪  SAVE" ; class="power-saver" ;;
    *)            text="󰹿  $profile" ; class="unknown" ;;
esac

printf '{"text":"%s","class":"%s"}\n' "$text" "$class"
