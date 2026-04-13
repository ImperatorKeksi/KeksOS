#!/bin/bash

# 1. Wir heben den Maulkorb wieder auf
systemctl --user unmask xdg-desktop-portal.service xdg-desktop-portal-gtk.service xdg-desktop-portal-wlr.service || true

# 2. Wir sagen dem Linux-Hintergrunddienst EXPLIZIT, dass wir "Sway" benutzen!
# Das war der Grund, warum er vorhin 25 Sekunden gesucht hat - er wusste nicht, auf welchem Desktop wir sind!
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=sway

# 3. Wir starten den Dienst jetzt sauber und sofort
systemctl --user restart xdg-desktop-portal.service || true

# 4. Waybar neustarten (und wir packen die Taskleisten-Icons wieder rein, weil es jetzt klappen wird!)
sed -i 's/"custom\/ordner"/"custom\/ordner", "wlr\/taskbar"/' ~/.config/waybar/config
killall waybar || true
waybar &
disown
