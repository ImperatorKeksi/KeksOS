#!/bin/bash
# KeksOS Phase 4: Comfort/Windows-like Experience Update

set -e

echo "--------------------------------------------------------"
echo "  🍩 KeksOS - The Comfort Update (Phase 4)"
echo "--------------------------------------------------------"

# 1. Deutsche Tastatur & Floating Windows in Sway einstellen
echo "[1/3] Richte deutsches Keyboard & Fenster-Layout ein..."
cat << 'EOF' >> ~/.config/sway/config

# --- Phase 4 Update ---
# Deutsches Tastaturlayout
input * {
    xkb_layout "de"
}

# Schwebende Fenster (Floating) wie in Windows
for_window [app_id=".*"] floating enable
for_window [class=".*"] floating enable
EOF

# Wofi Startmenü-Verhalten anpassen
sed -i 's/set \$menu wofi --show drun --style ~\/.config\/wofi\/style.css/set $menu wofi --show drun --location bottom-left --xoffset 5 --yoffset -45 --style ~\/.config\/wofi\/style.css/' ~/.config/sway/config

# 2. Waybar zur klassischen Taskleiste umbauen
echo "[2/3] Baue die klassischen Keks-Desktop Leiste..."
cat << 'EOF' > ~/.config/waybar/config
{
    "layer": "top",
    "position": "bottom",
    "height": 40,
    "spacing": 15,
    "modules-left": ["custom/startknopf", "custom/browser", "custom/ordner", "wlr/taskbar"],
    "modules-center": ["clock"],
    "modules-right": ["cpu", "memory", "tray"],

    "custom/startknopf": {
        "format": "🍪 Start",
        "on-click": "wofi --show drun --location bottom-left --xoffset 5 --yoffset -45 --style ~/.config/wofi/style.css",
        "tooltip": false
    },
    "custom/browser": {
        "format": "🌐",
        "on-click": "firefox",
        "tooltip": false
    },
    "custom/ordner": {
        "format": "📁",
        "on-click": "thunar",
        "tooltip": false
    },
    "wlr/taskbar": {
        "format": "{icon}",
        "icon-size": 20,
        "icon-theme": "Papirus-Dark",
        "tooltip-format": "{title}",
        "on-click": "activate",
        "on-click-middle": "close",
        "on-click-right": "close"
    },
    "tray": {
        "icon-size": 20,
        "spacing": 10
    }
}
EOF

# Neues Waybar CSS (angepasst für Startbutton und Taskbar)
cat << 'EOF' > ~/.config/waybar/style.css
* {
    border: none;
    border-radius: 10px;
    font-family: 'Outfit', sans-serif;
    font-size: 15px;
    min-height: 0;
}

window#waybar {
    background: rgba(45, 27, 20, 0.9);
    color: #fefae0;
    border-top: 1px solid rgba(212, 163, 115, 0.4);
    border-radius: 0px;
}

#custom-startknopf {
    padding: 0 15px;
    margin: 4px 5px;
    color: #fefae0;
    background: #d4a373;
    color: #2d1b14;
    font-weight: bold;
    border-radius: 10px;
}
#custom-startknopf:hover {
    background: #e6b889;
}

#custom-browser, #custom-ordner {
    padding: 0 12px;
    margin: 4px 2px;
    background: rgba(255, 255, 255, 0.05);
    border-radius: 10px;
}
#custom-browser:hover, #custom-ordner:hover {
    background: rgba(255, 255, 255, 0.15);
}

#taskbar button {
    padding: 0 10px;
    margin: 4px 2px;
    background: rgba(255, 255, 255, 0.05);
}
#taskbar button:hover {
    background: rgba(212, 163, 115, 0.4);
}
#taskbar button.active {
    background: rgba(212, 163, 115, 0.6);
    border-bottom: 2px solid #fefae0;
}

#clock, #cpu, #memory {
    padding: 0 12px;
    color: #d4a373;
}
EOF

echo "[3/3] Updates angewendet."
echo ""
echo "✨ KOMFORT-UPDATE ABGESCHLOSSEN! ✨"
echo "Druecke 'Windows-Taste + Shift + R', um die neue Taskleiste zu laden!"
