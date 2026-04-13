#!/bin/bash
# KeksOS Sugar Update (Phase 3)

set -e

echo "--------------------------------------------------------"
echo "  🍩 KeksOS - The Icing Update (Phase 3)"
echo "--------------------------------------------------------"

# 1. Pakete installieren
echo "[1/5] Installiere Apps (Browser, Ordner, Editor)..."
sudo apt update
sudo apt install -y firefox-esr thunar mousepad papirus-icon-theme dunst libnotify-bin cron

# 2. Hintergrundbild
echo "[2/5] Tapeziere die Cookie-Fabrik..."
mkdir -p ~/.config/sway
wget -qO ~/.config/sway/bg.jpg "https://images.unsplash.com/photo-1499636136210-6f4ee915583e?q=80&w=1920"

# Sway Konfiguration updaten (Hintergrundbild setzen)
sed -i 's/output \* bg #1a0f0a solid_color/output * bg ~\/.config\/sway\/bg.jpg fill/' ~/.config/sway/config

# Gaps reduzieren für Produktivität
sed -i 's/gaps inner 10/gaps inner 5/' ~/.config/sway/config

# 3. Wofi Design (The Jar) anwenden
echo "[3/5] Style den App-Launcher (The Jar)..."
mkdir -p ~/.config/wofi
cat << 'EOF' > ~/.config/wofi/style.css
window {
    margin: 0px;
    border: 2px solid rgba(212, 163, 115, 0.4);
    background-color: rgba(26, 15, 10, 0.95);
    border-radius: 15px;
    font-family: 'Fira Code', 'Outfit', sans-serif;
}

#input {
    margin: 10px;
    padding: 10px;
    border: 1px solid #d4a373;
    border-radius: 10px;
    background-color: #2d1b14;
    color: #fefae0;
    font-size: 16px;
}

#inner-box {
    margin: 5px;
    border: none;
    background-color: transparent;
}

#outer-box {
    margin: 5px;
    border: none;
    background-color: transparent;
}

#scroll {
    margin: 0px;
    border: none;
}

#text {
    margin: 5px;
    border: none;
    color: #bcb8b1;
}

#entry:selected {
    background-color: rgba(212, 163, 115, 0.2);
    border-radius: 8px;
    outline: none;
}

#entry:selected #text {
    color: #00f5ff;
    font-weight: bold;
}
EOF

# 4. Dunst (Notifications) konfigurieren
echo "[4/5] Richte den Ofen-Timer (Benachrichtigungen) ein..."
mkdir -p ~/.config/dunst
cat << 'EOF' > ~/.config/dunst/dunstrc
[global]
    # KeksOS Chocolate Theme
    font = Fira Code 10
    markup = full
    format = "<b>%s</b>\n%b"
    sort = yes
    indicate_hidden = yes
    alignment = left
    show_age_threshold = 60
    word_wrap = yes
    ignore_newline = no
    geometry = "300x50-20+40"
    shrink = no
    transparency = 10
    idle_threshold = 120
    monitor = 0
    follow = none
    sticky_history = yes
    history_length = 20
    show_indicators = yes
    line_height = 0
    separator_height = 2
    padding = 15
    horizontal_padding = 15
    separator_color = frame
    startup_notification = false

[frame]
    width = 2
    color = "#d4a373"

[urgency_low]
    background = "#1a0f0a"
    foreground = "#bcb8b1"
    timeout = 10

[urgency_normal]
    background = "#2d1b14"
    foreground = "#fefae0"
    timeout = 10

[urgency_critical]
    background = "#3d0a0a"
    foreground = "#00f5ff"
    frame_color = "#ff0000"
    timeout = 0
EOF

# 5. Der System-Bäcker (Witze Skript + Cron)
echo "[5/5] Bestelle automatische Kuchenlieferungen..."
cat << 'EOF' > ~/.local/bin/ofen-joke
#!/bin/bash
JOKES=(
    "Ding! Deine Kernel-Panic Chips sind fertig."
    "Wieso können Entwickler keine guten Bäcker sein? Weil sie den Teig immer neu kompilieren wollen."
    "Achtung: Der RAM läuft über. Ich hole schon mal den Wischmopp."
    "Neues Rezept freigeschaltet: Root-Rechte Vanillekipferl."
    "Keine Kekse in den Laufwerken verstecken!"
)
RANDOM_JOKE=${JOKES[$RANDOM % ${#JOKES[@]}]}
notify-send -u normal -t 5000 "🍪 Ofen-System" "$RANDOM_JOKE"
EOF
chmod +x ~/.local/bin/ofen-joke

# Setup Cron for user (every 15 minutes)
(crontab -l 2>/dev/null | grep -v "ofen-joke"; echo "*/15 * * * * XDG_RUNTIME_DIR=/run/user/$(id -u) ~/.local/bin/ofen-joke") | crontab -

echo ""
echo "✨ ZUCKERGUSS AUFGETRAGEN! ✨"
echo "Lade KeksOS neu, indem du 'Windows-Taste + Shift + R' drückst!"
echo "(Falls nichts passiert, schließe sway mit Windows+Shift+E und starte neu via 'startkeks')"
