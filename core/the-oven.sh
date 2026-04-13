#!/bin/bash

# =====================================================================
# KeksOS "The Oven" - System Configurator & Installer
# Version: 1.0.0
# Description: Installs "Crumbs DE" (Sway, Waybar) on minimal Debian
# =====================================================================

set -e # Beende Skript bei Fehler

echo "--------------------------------------------------------"
echo "  🍪 Willkommen bei KeksOS - The Oven (Installer)"
echo "--------------------------------------------------------"
echo "Baking your system to perfection..."
sleep 2

# 1. Update and install packages
echo ""
echo "[1/4] 🍰 Mische Zutaten zusammen (Pakete installieren)..."
sudo apt update
sudo apt install -y \
    sway swaybg waybar kitty wofi dunst \
    fonts-font-awesome fonts-firacode \
    curl wget git fastfetch htop \
    grim slurp wl-clipboard # Für Screenshots & Copy-Paste

# 2. Setup folders
echo ""
echo "[2/4] 🥣 Bereite die Backformen vor (Ordnerstruktur)..."
mkdir -p ~/.config/sway
mkdir -p ~/.config/waybar
mkdir -p ~/.config/kitty
mkdir -p ~/.config/dunst
mkdir -p ~/.local/bin

# 3. Create Configurations
echo ""
echo "[3/4] 🍯 Sprinkling the branding (Konfigurationen schreiben)..."

# Sway Config
cat << 'EOF' > ~/.config/sway/config
# KeksOS Sway Config
set $mod Mod4

# Font
font pango:Fira Code 10

# Apps
set $term kitty
set $menu wofi --show drun --style ~/.config/wofi/style.css

# Gaps & Design
gaps inner 10
gaps outer 5
default_border pixel 2
client.focused #d4a373 #2d1b14 #fefae0 #00f5ff #d4a373
client.unfocused #1a0f0a #1a0f0a #bcb8b1 #1a0f0a #1a0f0a

# Shortcuts
bindsym $mod+Return exec $term
bindsym $mod+q kill
bindsym $mod+d exec $menu
bindsym $mod+Shift+r reload
bindsym $mod+Shift+e exec swaynag -t warning -m 'KeksOS beenden?' -B 'Ja' 'swaymsg exit'

# Background & Bar
output * bg #1a0f0a solid_color
bar {
    swaybar_command waybar
}
EOF

# Waybar Config (Simulating Crumbs DE Taskbar)
cat << 'EOF' > ~/.config/waybar/config
{
    "layer": "top",
    "position": "bottom",
    "height": 40,
    "spacing": 10,
    "modules-left": ["sway/workspaces"],
    "modules-center": ["clock"],
    "modules-right": ["cpu", "memory"]
}
EOF

# Waybar CSS (Chocolate Theme)
cat << 'EOF' > ~/.config/waybar/style.css
* {
    border: none;
    border-radius: 20px;
    font-family: 'Outfit', sans-serif;
    font-size: 14px;
    min-height: 0;
}

window#waybar {
    background: rgba(45, 27, 20, 0.7);
    color: #fefae0;
    border: 1px solid rgba(212, 163, 115, 0.3);
}

#workspaces button {
    padding: 0 10px;
    color: #bcb8b1;
}

#workspaces button.focused {
    color: #d4a373;
    background: rgba(255, 255, 255, 0.1);
}

#clock, #cpu, #memory {
    padding: 0 10px;
    color: #d4a373;
}
EOF

# Kitty Terminal Theme
cat << 'EOF' > ~/.config/kitty/kitty.conf
font_family Fira Code
font_size 12.0
background #1a0f0a
foreground #00f5ff
cursor #00f5ff
selection_background #d4a373
window_padding_width 15
EOF

# 4. Keks Features
echo ""
echo "[4/4] 🍪 Ofen-System & Keks-Features aktivieren..."

# Das Kochbuch Skript
cat << 'EOF' > ~/.local/bin/kochbuch
#!/bin/bash
echo -e "\033[1;33m🍪 KeksOS - Das Kochbuch\033[0m"
echo "------------------------"
RECIPES=(
    "Oma's Schoko-Crossies: 200g Schoki, 100g Cornflakes. Kaltstellen."
    "Kernel-Panic Chips: 250g Mehl, 100g Zucker, 150g Butter. 180°C für 12 Min."
    "Root-Rechte Vanillekipferl: 200g Mehl, 175g Butter. sudo make."
)
RANDOM_RECIPE=${RECIPES[$RANDOM % ${#RECIPES[@]}]}
echo "Heutiges Rezept: $RANDOM_RECIPE"
EOF
chmod +x ~/.local/bin/kochbuch

# Ensure local bin is in PATH
if ! grep -q "PATH=\"\$HOME/.local/bin:\$PATH\"" ~/.bashrc; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
fi

# Set auto-start for Sway if logged in to tty1
if ! grep -q "sway" ~/.bash_profile 2>/dev/null; then
    echo 'if [ -z $DISPLAY ] && [ "$(tty)" = "/dev/tty1" ]; then' >> ~/.bash_profile
    echo '  exec sway' >> ~/.bash_profile
    echo 'fi' >> ~/.bash_profile
fi

echo ""
echo "✨ BING! Dein KeksOS ist fertig gebacken!"
echo "Bitte starte das System neu mit dem Befehl: sudo reboot"
echo "Nach dem Login landest du automatisch in deinem Crumbs DE."
