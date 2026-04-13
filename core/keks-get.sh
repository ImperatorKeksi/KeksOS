#!/bin/bash

# KeksOS: keks-get
# A package manager wrapper that makes everything sweeter.

if [ -z "$1" ]; then
    echo "Usage: keks-get [install | remove | update] [package]"
    exit 1
fi

COMMAND=$1
PKG=$2

case $COMMAND in
    "install")
        echo "🧁 Baking package: $PKG..."
        sleep 1
        echo "🥚 Mixing dependencies..."
        sleep 1
        echo "🔥 Into the oven..."
        # Actual command would go here:
        # sudo pacman -S --noconfirm $PKG || sudo apt install -y $PKG
        echo "✅ Served! $PKG is now part of your cookie jar."
        ;;
    "remove")
        echo "🧹 Crumbing package: $PKG..."
        echo "❌ Removed from the jar."
        ;;
    "update")
        echo "🍶 Refreshing the ingredients..."
        # sudo pacman -Syu || sudo apt update && sudo apt upgrade
        echo "✨ Everything is fresh!"
        ;;
    *)
        echo "⚠️  Command not found in the cookbook."
        ;;
esac
