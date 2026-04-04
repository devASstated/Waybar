# Tokyo Grid — Waybar Theme

## Palette
| Name     | Hex       | Used for                        |
|----------|-----------|---------------------------------|
| bg0      | #16161e   | top bar background              |
| bg1      | #13131a   | bottom bar background           |
| border   | #1a1b26   | separators                      |
| blue     | #7aa2f7   | cpu, active workspace           |
| cyan     | #7dcfff   | memory, weather                 |
| purple   | #bb9af7   | bluetooth, audio, powerprofile  |
| green    | #9ece6a   | network, battery, hypridle on   |
| orange   | #e0af68   | temperature, backlight, bal     |
| red      | #f7768e   | critical states, perf mode      |
| text     | #c0caf5   | clock, general text             |
| comment  | #565f89   | inactive workspaces, uptime     |

## Deploy
```bash
# 1. Back up current config
cp -r ~/.config/waybar ~/.config/waybar.bak

# 2. Copy files
cp config.jsonc style.css calendar.rasi ~/.config/waybar/
cp scripts/* ~/.config/waybar/scripts/
chmod +x ~/.config/waybar/scripts/*.sh

# 3. Reload
killall waybar && waybar &
```

## Notes
- Each module has a 3px left border in its accent color (circuit trace effect)
- Modules are separated by 1px vertical rules — no gaps, no margins
- Workspaces render as sharp 2px-radius tiles; active = filled blue
- Bottom bar is 2px shorter than top (26px vs 28px) for visual hierarchy
- `temperature` hwmon-path: check yours with `ls /sys/class/hwmon/hwmon*/temp*_input`
- Weather location: edit `scripts/weather.sh` and set LOCATION="YourCity"
