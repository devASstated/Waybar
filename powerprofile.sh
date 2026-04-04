#!/bin/bash
profile=$(powerprofilesctl get 2>/dev/null)
if [ -z "$profile" ]; then
    gov=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null)
    case "$gov" in
        performance) profile="performance" ;;
        powersave)   profile="power-saver"  ;;
        *)           profile="balanced"      ;;
    esac
fi

case "$profile" in
    performance)  text="󰒸  PERF" ; class="performance" ;;
    balanced)     text="󰸇  BAL"  ; class="balanced"    ;;
    power-saver)  text="󰸈  SAVE" ; class="power-saver" ;;
    *)            text="󰹿  $profile" ; class="unknown"    ;;
esac

printf '{"text":"%s","class":"%s"}\n' "$text" "$class"
