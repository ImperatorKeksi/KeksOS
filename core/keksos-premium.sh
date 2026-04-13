#!/bin/bash
# KeksOS Phase 6: Full Premium Polish

set -e

echo "--------------------------------------------------------"
echo "  🍩 KeksOS - The Premium Polish (Phase 6)"
echo "--------------------------------------------------------"

echo "[1/4] Installiere Premium Pakete (Login-Screen, Rofi, Treiber)..."
sudo apt update
# Wir installieren VirtualBox Treiber für Performance, greetd für Login und rofi für das Grid-Menü
# Hinweis: VirtualBox-Utils liegen oft im non-free repo, wir überspringen sie hier
sudo apt install -y greetd tuigreet rofi linux-headers-$(uname -r)

# 2. Login-Screen einrichten
echo "[2/4] Baue KeksOS Login-Gate (Greetd)..."
# Alte Auto-Login Hacks entfernen
sudo rm -rf /etc/systemd/system/getty@tty1.service.d/

# Greetd konfigurieren
sudo mkdir -p /etc/greetd
sudo bash -c 'cat << EOF > /etc/greetd/config.toml
[terminal]
vt = 1

[default_session]
# Wir nutzen tuigreet als geiles Konsolen-Interface
# Das startet nach dem Passwort automatisch Sway im Pixman Modus!
command = "tuigreet --time --greeting \"Willkommen in der Keks-Fabrik\" --theme \"border=magenta;text=cyan;prompt=green;time=red;action=blue;button=yellow;container=black;input=white\" --cmd \"env WLR_RENDERER=pixman sway --unsupported-gpu\""
user = "greeter"
EOF'

# Greetd als Standard aktivieren
sudo systemctl enable greetd

# 3. Rofi Startmenü (Windows 11 Grid) einrichten
echo "[3/4] Fliese das Startmenü im Windows 11 Kachel-Design..."
mkdir -p ~/.config/rofi
cat << 'EOF' > ~/.config/rofi/keksos.rasi
* {
    background-color: #2d1b14;
    text-color: #bcb8b1;
    font: "Outfit 12";
}

window {
    location: south;
    anchor: south;
    y-offset: -50px;
    width: 600px;
    border: 2px;
    border-radius: 15px;
    border-color: #d4a373;
    padding: 20px;
    background-color: rgba(26, 15, 10, 0.95);
}

mainbox {
    spacing: 20px;
}

inputbar {
    border: 1px;
    border-radius: 8px;
    padding: 10px;
    border-color: #d4a373;
    background-color: #1a0f0a;
    children: [ prompt, entry ];
}

prompt {
    text-color: #00f5ff;
    padding: 0px 10px 0px 0px;
}

entry {
    text-color: #fefae0;
}

listview {
    columns: 4;   /* Grid Layout !! */
    lines: 4;
    spacing: 10px;
    cycle: false;
    dynamic: true;
    layout: vertical;
}

element {
    orientation: vertical;
    padding: 15px;
    border-radius: 10px;
}

element-icon {
    size: 48px;
    horizontal-align: 0.5;
}

element-text {
    horizontal-align: 0.5;
    vertical-align: 0.5;
}

element selected {
    background-color: rgba(212, 163, 115, 0.2);
    text-color: #00f5ff;
}
EOF

# Sway und Waybar auf Rofi umstellen
sed -i 's|~/.local/bin/keks-menu|rofi -show drun -theme ~/.config/rofi/keksos.rasi|g' ~/.config/waybar/config
# Alte Wofi Toggle Hotfixes aus Sway entfernen
sed -i '/keks-menu/d' ~/.config/sway/config
sed -i '/bindsym --release Super_L/d' ~/.config/sway/config

# Rofi als exakte Windows Taste! Rofi togglet sich nativ selbst, kein Skript nötig!
echo "bindsym --release Super_L exec rofi -show drun -theme ~/.config/rofi/keksos.rasi" >> ~/.config/sway/config


# 4. Splash Animation auf echten Fullscreen zwingen
echo "[4/4] Stelle sicher, dass die Animation den Bildschirm sprengt..."
# Raus mit den alten Floating Regeln für Splash
sed -i '/app_id="splash"/d' ~/.config/sway/config

cat << 'EOF' >> ~/.config/sway/config

# Splash muss absolut ins Fullscreen!
for_window [app_id="splash"] fullscreen enable
# Wenn es beendet, Fokus für andere Apps freigeben
for_window [app_id="splash"] border pixel 0
EOF

# Die Animation stellen wir so ein, dass sie per Sleep startet und auf sich warten lässt
sed -i '/exec kitty --app-id splash/d' ~/.config/sway/config
echo 'exec sleep 1 && kitty --app-id splash -e ~/.local/bin/keks-splash' >> ~/.config/sway/config


echo ""
echo "✨ HIGH-END BETRIEBSSYSTEM GELADEN! ✨"
echo "Du bist fertig! Dein System ist komplett."
echo "Bitte mach GANZ am Ende einen 'sudo reboot'!"
