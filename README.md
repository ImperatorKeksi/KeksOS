# 🍪 KeksOS

> Eine eigene Linux-Distribution auf Basis von Debian 13 – mit individuellem Desktop-Environment, Boot-Experience und Automatisierungs-Framework.

![OS](https://img.shields.io/badge/Base-Debian%2013-red)
![DE](https://img.shields.io/badge/Desktop-Sway%20(Wayland)-blue)
![Scripts](https://img.shields.io/badge/Scripts-20+-green)
![Status](https://img.shields.io/badge/Status-Aktive%20Entwicklung-orange)

---

## 🎯 Was ist KeksOS?

KeksOS ist eine **vollständige Linux-Distribution**, die auf einem minimalen Debian 13 (Trixie) aufbaut und ein komplett eigenes Desktop-Environment namens **"Crumbs DE"** mitbringt.

Das Ziel: Ein modernes, schnelles und ästhetisches Linux-System, das über **automatisierte Shell-Skripte** von Grund auf installiert und konfiguriert wird – ohne manuelle Eingriffe.

## ✨ Features

### 🖥️ Crumbs Desktop Environment
- **Sway** – Wayland-basierter Tiling Window Manager
- **Waybar** – Anpassbare Taskbar mit System-Monitoring (CPU, RAM, Workspaces)
- **Kitty Terminal** – GPU-beschleunigtes Terminal mit Fira Code Font
- **Wofi** – App-Launcher im Spotlight-Stil
- **Dunst** – Notification-Daemon

### 🎨 Custom Theming
- Durchgängiges Dark-Theme mit **Chocolate-Farbpalette**
- Abgestimmte Farben über Sway, Waybar, Terminal und Login
- Cyan-Akzente auf dunklem Schoko-Hintergrund
- Neon-Cursor und Selection-Highlighting

### 🔐 Login & Boot
- **SDDM** – Custom Login-Theme
- **Hacker-Style Boot-Animation** – Eigene Plymouth/Boot-Sequenz
- **Auto-Login** zu Sway über TTY1 (optional konfigurierbar)

### 📦 Installations-Framework
Über **20 Shell-Skripte** decken den gesamten Installationsprozess ab:

| Skript | Funktion |
|--------|----------|
| `the-oven.sh` | 🍪 Haupt-Installer: Pakete, Configs, Desktop-Setup |
| `keksos-premium.sh` | Erweiterte Features und Optimierungen |
| `keksos-hacker.sh` | Hacker-Style Boot-Animation & Theming |
| `keksos-windows.sh` | Windows-ähnliche Bedienelemente |
| `keksos-sugar.sh` | Visuelle Verfeinerungen und Extras |
| `final-waybar.sh` | Finalisierte Waybar-Konfiguration |
| `keksos-hotfix.sh` | Bugfixes und Stabilitätsupdates |
| `keksos-hotfix-sddm.sh` | SDDM Login-Manager Fixes |
| `keksos-autologin.sh` | Auto-Login Konfiguration |
| `keks-get.sh` | Eigener Paketmanager-Wrapper |
| `dbus-fix.sh` | D-Bus Session-Fixes für Sway |
| `portal.sh` | Portal-Setup für Wayland |
| `nuke-waybar.sh` | Waybar komplett zurücksetzen |
| `mask.sh` | Service-Masking für Clean-Boot |
| ... | und weitere |

### 🌐 Web-Showcase
KeksOS enthält zusätzlich eine **eigene Landing Page** (`keksos-v2/`), die das Projekt visuell präsentiert.

## 🚀 Installation

### Voraussetzungen
- Frische **Debian 13 (Trixie) Minimal-Installation** (ohne Desktop)
- Internet-Verbindung
- Root/Sudo Zugriff

### Quickstart
```bash
# Repository klonen
git clone https://github.com/ImperatorKeksi/KeksOS.git
cd KeksOS/core

# Hauptinstaller ausführen
chmod +x the-oven.sh
./the-oven.sh

# System neustarten
sudo reboot
```

Nach dem Neustart landest du automatisch im Crumbs Desktop Environment.

### Erweiterte Konfiguration
```bash
# Hacker-Boot Animation
./keksos-hacker.sh

# Premium Features
./keksos-premium.sh

# Windows-ähnliche Bedienung
./keksos-windows.sh
```

## 📁 Projektstruktur

```
KeksOS/
├── core/                       # Installations- und Konfigurationsskripte
│   ├── the-oven.sh             # Haupt-Installer
│   ├── keksos-premium.sh       # Premium Features
│   ├── keksos-hacker.sh        # Boot-Animation & Hacker-Theme
│   ├── keksos-windows.sh       # Windows-ähnliche Bedienung
│   ├── keksos-sugar.sh         # Visuelle Extras
│   ├── final-waybar.sh         # Waybar Finalisierung
│   ├── keksos-hotfix.sh        # Bugfixes
│   ├── keksos-hotfix-sddm.sh   # SDDM Fixes
│   ├── keksos-autologin.sh     # Auto-Login Setup
│   ├── keks-get.sh             # Paketmanager-Wrapper
│   ├── dbus-fix.sh             # D-Bus Fixes
│   ├── sway_config_snippet.conf# Sway Config-Vorlage
│   └── ...                     # Weitere Skripte
├── keksos-v2/                  # Web-Showcase Landing Page
│   ├── index.html
│   ├── script.js
│   └── style.css
└── README.md
```

## 🛠️ Tech-Stack

- **Base OS:** Debian 13 (Trixie)
- **Window Manager:** Sway (Wayland)
- **Taskbar:** Waybar
- **Terminal:** Kitty
- **Launcher:** Wofi
- **Notifications:** Dunst
- **Login:** SDDM
- **Scripting:** Bash
- **Fonts:** Fira Code, Font Awesome

## 💡 Hintergrund

KeksOS ist ein Passion-Projekt, das mein Verständnis von **Linux-Systemadministration** auf die Probe stellt. Jede Komponente – vom Boot-Prozess über die Desktop-Konfiguration bis zum Theming – wurde per Hand konfiguriert und automatisiert.

Das Projekt demonstriert:
- Tiefes Verständnis der Linux-Systemarchitektur
- Shell-Scripting auf fortgeschrittenem Niveau
- Desktop-Environment Design und Konfiguration
- Automatisierung komplexer Installationsprozesse

---

**Entwickelt von [Nico Kaschube](https://github.com/ImperatorKeksi)** | Fachpraktiker für IT-Systemelektronik
