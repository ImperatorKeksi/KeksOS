#!/bin/bash
# KeksOS Final Waybar JSON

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

killall waybar || true
waybar &
disown
