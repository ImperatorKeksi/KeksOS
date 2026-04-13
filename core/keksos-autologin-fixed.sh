#!/bin/bash
# KeksOS Phase 5: Auto-Login & Welcome Animation + Error Fixer

set -e

echo "--------------------------------------------------------"
echo "  🍩 KeksOS - Auto-Login & Welcome Animation"
echo "--------------------------------------------------------"

# 0. Hotfix: Entferne alte, kaputte Windows-Tasten-Bindungen!
sed -i '/bindsym --release Super_L/d' ~/.config/sway/config
echo "bindsym --release Super_L exec ~/.local/bin/keks-menu" >> ~/.config/sway/config
sed -i '/output \* mode 1920x1080/d' ~/.config/sway/config

# 1. Systemd Auto-Login einrichten (Braucht Sudo-Rechte)
echo "[1/4] Umgehe das schwarze Login-Fenster..."
sudo mkdir -p /etc/systemd/system/getty@tty1.service.d/
sudo bash -c 'cat << EOF > /etc/systemd/system/getty@tty1.service.d/override.conf
[Service]
ExecStart=
ExecStart=-/sbin/agetty --autologin nico --noclear %I $TERM
EOF'

sudo systemctl daemon-reload

# 2. Bash_Profile wiederherstellen (mit Sicherungs-Flags für VM)
echo "[2/4] Zünde den automatischen Ofen-Start..."
cat << 'EOF' > ~/.bash_profile
if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
  # Automatischer Start der grafischen Oberfläche mit Software-Rendering Fallback
  exec env WLR_RENDERER=pixman sway --unsupported-gpu
fi
EOF

# 3. Keks-Splash Animation schreiben
echo "[3/4] Zeichne die ASCII-Ofen-Animation..."
mkdir -p ~/.local/bin
cat << 'EOF' > ~/.local/bin/keks-splash
#!/bin/bash

# Warte kurz, bis der Desktop komplett geladen ist
sleep 1

# Verstecke den Cursor
tput civis

echo -e "\e[38;2;212;163;115m" # Keks-Farbe
clear
echo "Starte KeksOS Ofensystem..."
echo "  [          ]"
sleep 1

clear
echo "Heize Ofen vor... 150°"
echo "  [====      ]"
sleep 1

clear
echo "Ofen ist heiß. Keks wird gebacken!"
echo "  [==========]"
sleep 1
clear

# Finale Animation: Ein riesiger ASCII Keks
echo -e "\e[38;2;212;163;115m"
cat << 'ART'
      .,.,.
    ,       ,
  ,   .   .   ,
 ,  .  (.)  .  ,
 ,   (.)  . (.) ,
  ,   .    .   ,
    ,       ,
      `"""`
ART

echo -e "\e[38;2;0;245;255m" # Neon Cyan
echo "================================================="
echo "   OFEN BEREIT! Willkommen Chef-Bäcker Nico!"
echo "================================================="
echo -e "\e[0m"

sleep 3
# Cursor wieder anzeigen
tput cnorm
EOF
chmod +x ~/.local/bin/keks-splash

# Lösche potenzielle alte Splash-Einträge
sed -i '/app_id="splash"/d' ~/.config/sway/config
sed -i '/exec kitty.*splash/d' ~/.config/sway/config

# 4. Splash in der Sway Config als zentriertes Popup registrieren
echo "[4/4] Binde die Animation in den Desktop ein..."
cat << 'EOF' >> ~/.config/sway/config

# --- Phase 5 Update ---
# Splash Screen Fenster-Regeln (In der Mitte schweben, kein Rand)
for_window [app_id="splash"] floating enable
for_window [app_id="splash"] resize set 500 300
for_window [app_id="splash"] move position center
for_window [app_id="splash"] border pixel 2
for_window [app_id="splash"] border color #d4a373

# Animation beim Start ausführen
exec kitty --app-id splash -e ~/.local/bin/keks-splash
EOF

echo ""
echo "✨ AUTO-LOGIN & SPLASH INSTALLIERT! ✨"
echo "Bitte starte die Virtuelle Maschine neu, um das Spektakel zu sehen!"
echo "Befehl: sudo reboot"
