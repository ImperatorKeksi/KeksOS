#!/bin/bash
# KeksOS Menu Fix - Windows 11 Style

set -e

# Wofi Startmenü auf "Unten Mittig" stellen (Windows 11 Style)
mkdir -p ~/.config/wofi
cat << 'EOF' > ~/.config/wofi/config
location=bottom
yoffset=-10
xoffset=0
width=500
height=600
allow_images=true
EOF

# Waybar Klick-Verhalten fixen (zwingt Wofi wirklich zentriert nach unten)
sed -i 's/"on-click": "wofi.*"/"on-click": "wofi --show drun -p Suche... --style ~\/.config\/wofi\/style.css"/' ~/.config/waybar/config

# Die Windows-Taste "allein" belegen (Wenn man Windows drückt und wieder loslässt, öffnet sich das Menü!)
cat << 'EOF' >> ~/.config/sway/config

# Windows-Taste öffnet das Keks-Startmenü
bindsym --release Super_L exec wofi --show drun -p Suche... --style ~/.config/wofi/style.css
EOF

echo ""
echo "✨ WINDOWS 11 STARTMENÜ FIX ANGEWENDET! ✨"
echo "Druecke 'Windows-Taste + Shift + R' zum Neuladen."
