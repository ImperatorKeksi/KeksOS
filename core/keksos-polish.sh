#!/bin/bash
# KeksOS Final Polish: Toggle-Menü & Fullscreen Auflösung

set -e

# 1. Das Toggle-Skript für Wofi (Startmenü auf/zu)
mkdir -p ~/.local/bin
cat << 'EOF' > ~/.local/bin/keks-menu
#!/bin/bash
if pgrep -x "wofi" > /dev/null
then
    killall wofi
else
    wofi --show drun -p Suche... --style ~/.config/wofi/style.css
fi
EOF
chmod +x ~/.local/bin/keks-menu

# 2. Sway Config anpassen (Windows-Taste & Fullscreen)
# Wir setzen die Auflösung auf Full-HD (1920x1080), damit der schwarze Rand verschwindet!
cat << 'EOF' >> ~/.config/sway/config

# KeksOS Fullscreen-Auflösung (VirtualBox Fix)
output * mode 1920x1080

# Windows-Taste (Super) triggert jetzt das Auf/Zu-Skript!
bindsym --release Super_L exec ~/.local/bin/keks-menu
EOF

# 3. Waybar anpassen (Start-Button nutzt jetzt das Toggle-Skript)
sed -i 's/"on-click": "wofi.*"/"on-click": "~\/.local\/bin\/keks-menu"/' ~/.config/waybar/config

echo "✨ POLISH ERFOLGREICH! ✨"
echo "Drücke 'Windows-Taste + Shift + R', um die Auflösung und das Menü zu laden!"
