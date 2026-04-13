#!/bin/bash
# KeksOS Absolute Waybar Bulletproof

# Wir überschreiben die Konfiguration komplett ohne tiefgreifende Module wie wlr/taskbar! 
# Das MUSS auf jedem System booten!
cat << 'EOF' > ~/.config/waybar/config
{
    "layer": "bottom",
    "position": "bottom",
    "height": 45,
    "modules-left": ["custom/startknopf", "custom/browser", "custom/ordner"],
    "modules-center": ["clock"],
    "modules-right": [],

    "custom/startknopf": {
        "format": "🍪 Start",
        "on-click": "~/.local/bin/keks-menu"
    },
    "custom/browser": {
        "format": "🌐",
        "on-click": "firefox"
    },
    "custom/ordner": {
        "format": "🗂️",
        "on-click": "thunar"
    },
    "clock": {
        "format": "{:%H:%M}"
    }
}
EOF

killall waybar || true
waybar &
disown
