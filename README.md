# Synthwave — Waybar Theme

## Palette
| Name    | Hex       | Used for                         |
|---------|-----------|----------------------------------|
| bg      | #0d0821   | bar background                   |
| pink    | #ff79c6   | clock, active workspace, border  |
| cyan    | #80ffea   | cpu, network, weather            |
| purple  | #bd93f9   | memory, bluetooth, powerprofile  |
| orange  | #ffb86c   | temperature, backlight, balanced |
| green   | #50fa7b   | battery, power-saver, hypridle   |
| yellow  | #f1fa8c   | brightness                       |
| red     | #ff5555   | critical states, perf mode       |
| comment | #6272a4   | inactive workspaces              |
| dim     | #44475a   | uptime, disabled states          |
| text    | #f8f8f2   | general text                     |

## Architecture
- **Single bar** at top — no bottom bar
- Clock is the centerpiece: 14px bold pink, letter-spaced
- All modules separated by subtle vertical rules
- Bottom border of bar is a solid pink accent line
- Workspaces: underline style, only occupied render

## Deploy
```bash
git checkout -b theme/synthwave
cp -r ~/downloads/synthwave/* ~/.config/waybar/
chmod +x ~/.config/waybar/scripts/*.sh
killall waybar && waybar &
```

## Notes
- Single bar means all stats fit left, clock center, controls right
- Uptime shown in dim color — visible but unobtrusive
- `on-click` btop, pavucontrol, nmtui, blueman all wired
- Calendar popup: click clock → rofi popup with ←/→ month navigation
- Wifi toggle uses `nmcli -t -f WIFI radio` for reliable state detection
