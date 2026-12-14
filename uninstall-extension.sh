#!/usr/bin/env bash
set -euo pipefail
UUID='quick-share@local'
EXT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/gnome-shell/extensions/$UUID"
if command -v gnome-extensions >/dev/null 2>&1; then
    gnome-extensions disable "$UUID" >/dev/null 2>&1 || true
fi
rm -rf -- "$EXT_DIR"
NAUTILUS_EXT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/nautilus-python/extensions"
rm -f -- "$NAUTILUS_EXT_DIR/packet_nautilus.py"
echo "Removed GNOME extension from $EXT_DIR"
echo "Removed Packet's Files menu integration from $NAUTILUS_EXT_DIR"
echo 'Packet itself was left installed.'
