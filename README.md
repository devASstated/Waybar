# Waybar — Aura Dark Setup

## Files
```
~/.config/waybar/
├── config.jsonc          ← two-bar config (top + bottom)
├── style.css             ← Aura Dark theme
├── mocha.css             ← expanded Catppuccin palette
└── scripts/
    ├── weather.sh        ← wttr.in weather
    └── uptime.sh         ← formatted uptime
```

## Deploy
```bash
# 1. Back up old config
cp -r ~/.config/waybar ~/.config/waybar.bak

# 2. Copy files
cp config.jsonc style.css mocha.css ~/.config/waybar/
mkdir -p ~/.config/waybar/scripts
cp scripts/weather.sh scripts/uptime.sh ~/.config/waybar/scripts/

# 3. Make scripts executable
chmod +x ~/.config/waybar/scripts/weather.sh
chmod +x ~/.config/waybar/scripts/uptime.sh

# 4. Reload waybar
killall waybar && waybar &
```

## On-click dependencies
| Module      | Action         | Package needed     |
|-------------|----------------|--------------------|
| cpu/memory  | opens btop     | `btop`             |
| pulseaudio  | opens pavucontrol | `pavucontrol`   |
| network     | opens nmtui    | `networkmanager`   |
| bluetooth   | opens blueman  | `blueman`          |
| weather     | opens wttr.in  | browser            |

> **Terminal**: On-click commands use `kitty`. Change to `foot`, `alacritty`, etc. as needed.

## Temperature sensor
If the temperature module shows N/A, find your sensor path:
```bash
ls /sys/class/hwmon/hwmon*/temp*_input
# Then update "hwmon-path" in config.jsonc accordingly
```

## Weather location
Edit `scripts/weather.sh` and set `LOCATION="YourCity"` if auto-detect gives wrong results.
