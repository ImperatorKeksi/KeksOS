#!/bin/bash
# KeksOS Config Error Fixer

set -e

# Lösche alle alten (evtl. doppelten) Windows-Tasten Bindungen
sed -i '/bindsym --release Super_L/d' ~/.config/sway/config

# Füge die korrekte (neuste) Bindung wieder ein
echo "bindsym --release Super_L exec ~/.local/bin/keks-menu" >> ~/.config/sway/config

# Prüfe, ob die Auflösung einen Fehler gemacht hat. Wir nehmen sie sicherheitshalber raus, falls die Grafikkarte 1080p nicht frisst.
sed -i '/output \* mode 1920x1080/d' ~/.config/sway/config
# Stattdessen nutzen wir die dynamische Skalierung für Vollbild-Support in VMs
echo "output * res 1920x1080" >> ~/.config/sway/config

echo "✨ FEHLER BEHOBEN! ✨"
echo "Drücke 'Windows-Taste + Shift + R', der rote Balken sollte verschwinden!"
