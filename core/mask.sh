#!/bin/bash
# KeksOS Portal Mask Fix

# Maste die störrischen Portal-Dienste, damit D-Bus sofort aufgibt anstatt 25 Sekunden zu laden
systemctl --user mask xdg-desktop-portal-gtk.service xdg-desktop-portal.service xdg-desktop-portal-wlr.service || true

# Starte Waybar sofort neu
killall waybar || true
waybar &
disown
