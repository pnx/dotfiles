#!/bin/bash
set -euo pipefail

BASE_PATH=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")

if [ -f /usr/lib/kbd/keymaps/xkb/us.map.gz ]; then
    VC_DIR=/usr/lib/kbd/keymaps/xkb
    VC_MAP=pnx-us-se.xkb.map

    {
        gzip -dc "$VC_DIR/us.map.gz"
        printf '\n'
        cat "$BASE_PATH/pnx-us-se.xkb.map"
    } | gzip -c | sudo tee "$VC_DIR/pnx-us-se.map.gz" > /dev/null

elif [ -f /usr/share/kbd/keymaps/i386/qwerty/us.map.gz ]; then
    VC_DIR=/usr/share/kbd/keymaps/i386/qwerty
    VC_MAP=pnx-us-se.map

    # Install console keymap
    gzip -c "$BASE_PATH/$VC_MAP" |
        sudo tee "$VC_DIR/pnx-us-se.map.gz" > /dev/null

else
    echo "Unable to detect supported console keymap location." >&2
    exit 1
fi

echo "Installing $VC_MAP to $VC_DIR"

# Validate the keymap before installation
loadkeys --mktable "$BASE_PATH/$VC_MAP" > /dev/null

# Install graphical XKB keymap
mkdir -p "$HOME/.config"
ln -sfr "$(realpath "$BASE_PATH/../xkb")" "$HOME/.config/"

# Configure keyboard layouts
sudo localectl --no-convert set-x11-keymap pnx-us-se
sudo localectl --no-convert set-keymap pnx-us-se
