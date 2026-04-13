#!/bin/bash
# KeksOS Emergency & SDDM Theming

set -e

echo "Repariere System..."

# 1. WAYBAR FIX (JSON Syntax reparieren, Taskleiste zurückholen)
cat << 'EOF' > ~/.config/waybar/config
{
    "layer": "bottom",
    "position": "bottom",
    "height": 45,
    "spacing": 5,
    "modules-left": ["custom/startknopf", "custom/browser", "custom/ordner", "wlr/taskbar"],
    "modules-center": ["clock"],
    "modules-right": ["battery", "memory"],

    "custom/startknopf": {
        "format": "🍪 Start",
        "on-click": "~/.local/bin/keks-menu",
        "tooltip": false
    },
    "custom/browser": {
        "format": "🌐",
        "on-click": "firefox",
        "tooltip": false
    },
    "custom/ordner": {
        "format": "🗂️",
        "on-click": "thunar",
        "tooltip": false
    },
    "wlr/taskbar": {
        "format": "{icon}",
        "icon-size": 24,
        "on-click": "activate"
    },
    "clock": {
        "format": "{:%H:%M}",
        "tooltip": true,
        "tooltip-format": "{:%Y-%m-%d}"
    },
    "battery": {
        "format": "{capacity}%",
        "format-charging": "⚡ {capacity}%"
    },
    "memory": {
        "format": "{percentage}% RAM"
    }
}
EOF

# 2. SDDM THEME (Hacker & Cookie Style)
echo "Baue das Keks-Hacker Login Menü..."
sudo mkdir -p /etc/sddm.conf.d
sudo bash -c 'cat << EOF > /etc/sddm.conf.d/theme.conf
[Theme]
Current=debian-breeze
EOF'

# Kopiere das Desktop-Hintergrundbild in den SDDM Ordner
sudo cp ~/.config/sway/background.jpg /usr/share/sddm/themes/debian-breeze/default-background.jpg || true

# Passe das Breeze Theme an
sudo bash -c 'cat << EOF > /usr/share/sddm/themes/debian-breeze/theme.conf.user
[General]
background=default-background.jpg
type=image
color=#1a0f0a
font=Fira Code
showMediaControls=false
EOF'

# 3. ROFI STARTMENÜ FIX
echo "Repariere Startmenü Klick..."
chmod +x ~/.local/bin/keks-menu

echo "Erledigt!"
