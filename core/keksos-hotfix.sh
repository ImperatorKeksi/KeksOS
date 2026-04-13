#!/bin/bash
# KeksOS Hotfix: Fenster-Farben (GTK) & Startmenü-Position

set -e

echo "--------------------------------------------------------"
echo "  🍩 KeksOS - The Chocolate Hotfix"
echo "--------------------------------------------------------"

# 1. Startmenü (Wofi) Position fixen
# Wofi springt manchmal nach oben links, wenn die Y-Achse negativ ist.
# Wir setzen feste Größen und positive Offsets.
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

# 2. GTK Theme (Thunar & Co in Keks-Farben)
echo "Streiche die weißen Fenster schokobraun an..."
mkdir -p ~/.config/gtk-3.0
cat << 'EOF' > ~/.config/gtk-3.0/settings.ini
[Settings]
gtk-theme-name=Adwaita-dark
gtk-icon-theme-name=Papirus-Dark
gtk-font-name=Outfit 10
gtk-application-prefer-dark-theme=1
EOF

# GTK Custom CSS (Erzwingt Chocolate-Farben)
cat << 'EOF' > ~/.config/gtk-3.0/gtk.css
@define-color theme_bg_color #2d1b14;
@define-color theme_fg_color #fefae0;
@define-color theme_base_color #1a0f0a;
@define-color theme_text_color #bcb8b1;
@define-color theme_selected_bg_color #d4a373;
@define-color theme_selected_fg_color #1a0f0a;

window {
    background-color: @theme_bg_color;
    color: @theme_fg_color;
}

entry {
    background-color: @theme_base_color;
    color: @theme_text_color;
}
EOF

# Dasselbe für GTK-4.0 (z.B. neuere Apps)
mkdir -p ~/.config/gtk-4.0
cp ~/.config/gtk-3.0/settings.ini ~/.config/gtk-4.0/
cp ~/.config/gtk-3.0/gtk.css ~/.config/gtk-4.0/

echo ""
echo "✨ HOTFIX ANGEWENDET! ✨"
echo "Druecke 'Windows-Taste + Shift + R' zum Neuladen."
echo "Schliesse Thunar und oeffne ihn neu, um das braune Windows-Design zu bewundern!"
