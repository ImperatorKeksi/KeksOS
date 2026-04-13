#!/bin/bash
# KeksOS Phase 7: SDDM Login & Hacker-Animations Update

set -e

echo "--------------------------------------------------------"
echo "  🍩 KeksOS - Hollywood Hacker Update"
echo "--------------------------------------------------------"

# 1. SDDM & Relaunch des Logins
echo "[1/4] Erbaue das Mainframe-Login-Gate..."
sudo apt update
sudo apt install -y sddm

# Greetd restlos ausschalten (falls installiert)
sudo systemctl disable greetd || true
sudo systemctl stop greetd || true

# SDDM als neuen Chef anmelden
echo "/usr/sbin/sddm" | sudo tee /etc/X11/default-display-manager > /dev/null
sudo systemctl enable sddm

# Da SDDM eine spezielle Session braucht, um Sway mit Pixman (Software-Render) zu starten, bauen wir eine!
sudo mkdir -p /usr/share/wayland-sessions
sudo bash -c 'cat << EOF > /usr/share/wayland-sessions/keksos-sway.desktop
[Desktop Entry]
Name=KeksOS (Sway)
Comment=An i3-compatible Wayland compositor
Exec=env WLR_RENDERER=pixman sway --unsupported-gpu
Type=Application
EOF'

# 2. Rofi "Start-Menü" Reparieren!
echo "[2/4] Kalibriere die Plasma-Startkacheln..."

mkdir -p ~/.config/rofi
# Wir verzeihen rofi jegliche Syntaxfehler, die vorher vielleicht im Rasi waren, indem wir es simpler machen
cat << 'EOF' > ~/.config/rofi/config.rasi
configuration {
    modi: "window,run,drun";
    show-icons: true;
    font: "Outfit 12";
}

@theme "keksos-grid"
EOF

cat << 'EOF' > ~/.config/rofi/keksos-grid.rasi
* {
    bg-col:  #2d1b14;
    bg-col-light: #1a0f0a;
    border-col: #d4a373;
    selected-col: rgba(212, 163, 115, 0.4);
    blue: #00f5ff;
    fg-col: #fefae0;
    fg-col2: #bcb8b1;
}

window {
    width: 600px;
    height: 400px;
    border: 3px;
    border-color: @border-col;
    background-color: @bg-col;
    y-offset: -40px;
    location: south;
    anchor: south;
}

mainbox {
    background-color: @bg-col;
    children: [inputbar, listview];
}

inputbar {
    children: [prompt,entry];
    background-color: @bg-col-light;
    border-radius: 5px;
    padding: 10px;
    margin: 10px;
}

prompt {
    background-color: @bg-col-light;
    padding: 6px;
    text-color: @blue;
}

entry {
    padding: 6px;
    text-color: @fg-col;
    background-color: @bg-col-light;
}

listview {
    border: 0px;
    padding: 10px;
    margin: 10px;
    columns: 4;
    background-color: @bg-col;
    dynamic: true;
}

element {
    padding: 10px;
    background-color: @bg-col;
    text-color: @fg-col2;
    orientation: vertical;
}

element-icon {
    size: 40px;
    horizontal-align: 0.5;
}

element-text {
    horizontal-align: 0.5;
    vertical-align: 0.5;
    text-color: inherit;
}

element selected {
    background-color: @selected-col;
    text-color: @blue;
}
EOF

# Toggle-Skript für Rofi schreiben (Wenn Rofi läuft -> Kille es. Wenn nicht -> Starte es!)
mkdir -p ~/.local/bin
cat << 'EOF' > ~/.local/bin/keks-menu
#!/bin/bash
if pgrep -x "rofi" > /dev/null
then
    killall rofi
else
    rofi -show drun -theme ~/.config/rofi/keksos-grid.rasi
fi
EOF
chmod +x ~/.local/bin/keks-menu

# Alte Waybar & Sway Bindings löschen und durch das sichere Toggle-Skript ersetzen
sed -i 's/"on-click": "rofi.*"/"on-click": "~\/.local\/bin\/keks-menu"/' ~/.config/waybar/config
sed -i '/bindsym --release Super_L/d' ~/.config/sway/config
echo "bindsym --release Super_L exec ~/.local/bin/keks-menu" >> ~/.config/sway/config


# 3. EPISCHE HACKER ANIMATION
echo "[3/4] Injiziere das Hacker-Startprotokoll..."
cat << 'EOF' > ~/.local/bin/keks-splash
#!/bin/bash
# Hacker Boot Sequence
sleep 0.5
tput civis
clear

# Variablen für Geometrie
COLS=$(tput cols)
LINES=$(tput lines)

# Zentrierte Ausgabe-Funktion
print_center() {
    local text="$1"
    local color="$2"
    local text_len=${#text}
    local start_col=$(( (COLS - text_len) / 2 ))
    tput cuf $start_col
    echo -e "${color}${text}\e[0m"
}

# Abstand von oben
tput cup $((LINES / 4)) 0

# Hacker Zeilen
print_center "[*] Initialisiere KeksOS Mainframe..." "\e[38;2;0;245;255m"
sleep 0.3
print_center "[+] Umgehe lokale Sicherheitsprotokolle..." "\e[38;2;0;255;0m"
sleep 0.4
print_center "[!] FIREWALL WARNUNG: Port 80 verbrannt!" "\e[38;2;255;0;0m"
sleep 0.3
print_center "[*] Injiziere frische Zuckerguss-Dependencies..." "\e[38;2;0;245;255m"
sleep 0.6
print_center ">>> Scanne Dateisystem nach Rezepten... 42.133 gefunden." "\e[38;2;0;255;0m"
sleep 0.4
print_center ">>> Heize Ofen-Kern-Reaktor auf exakt 180°C..." "\e[38;2;0;245;255m"
sleep 0.5
print_center "[OK] Alle Systeme bereit." "\e[38;2;0;255;0m"
echo ""
sleep 0.6

# Ladebalken Zentriert
bar_start=$(( (COLS - 30) / 2 ))
tput cup $((LINES / 4 + 10)) $bar_start
echo -ne "\e[38;2;212;163;115m["
for i in {1..30}; do
    echo -n "█"
    sleep 0.05
done
echo -e "]\e[0m"
sleep 0.3

clear

# ASCII Keks exakt in der Mitte berechnen
ascii=(
"      .,.,.      "
"    ,       ,    "
"  ,   .   .   ,  "
" ,  .  (.)  .  , "
" ,   (.)  . (.) ,"
"  ,   .    .   , "
"    ,       ,    "
"      \`\"\"\"\`      "
)

# Startposition für den Keks (Höhe und Breite)
keks_start_line=$(( (LINES - 12) / 2 ))

for i in "${!ascii[@]}"; do
    tput cup $((keks_start_line + i)) 0
    print_center "${ascii[$i]}" "\e[38;2;212;163;115m"
    sleep 0.1
done

echo ""
echo ""
print_center "===========================================================" "\e[38;2;0;255;0m"
print_center "   OFEN HEISS! SYSTEM ENTSPERRT. WILLKOMMEN CHEF NICO!  " "\e[38;2;0;255;0m"
print_center "===========================================================" "\e[38;2;0;255;0m"

sleep 3
tput cnorm
EOF

echo "[4/4] Finalisiere Setup..."
echo "Done."
echo "Bitte führe nun GANZ ZUM SCHLUSS folgenden Befehl ein:"
echo "sudo reboot"
