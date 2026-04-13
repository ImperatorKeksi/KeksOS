#!/bin/bash
# KeksOS Taskbar Fixer (Entfernt den kaputten Portal-Service)

sed -i 's/, "wlr\/taskbar"//' ~/.config/waybar/config

# Starte Waybar sofort neu, um es zu testen!
killall waybar || true
waybar &
disown
