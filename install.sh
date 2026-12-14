#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
UUID='quick-share@local'
EXT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/gnome-shell/extensions/$UUID"
NAUTILUS_EXT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/nautilus-python/extensions"

trap 'status=$?; echo "Setup stopped on line ${LINENO} (exit ${status})." >&2; exit "$status"' ERR

if ! command -v flatpak >/dev/null 2>&1; then
    echo 'Flatpak is required. Install it with: sudo apt install flatpak' >&2
    exit 1
fi

echo 'Adding Flathub and installing Packet…'
flatpak remote-add --user --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install --user --noninteractive flathub io.github.nozwock.Packet

echo 'Preparing Packet’s Files integration…'
mkdir -p "$NAUTILUS_EXT_DIR"
flatpak override --user --filesystem="$NAUTILUS_EXT_DIR" io.github.nozwock.Packet
PACKET_LOCATION="$(flatpak info --show-location io.github.nozwock.Packet)"
PACKET_NAUTILUS_PLUGIN="$PACKET_LOCATION/files/share/packet/plugins/packet_nautilus.py"
if [[ ! -f "$PACKET_NAUTILUS_PLUGIN" ]]; then
    echo "Packet's Nautilus plugin was not found at: $PACKET_NAUTILUS_PLUGIN" >&2
    exit 1
fi
if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y python3-dbus python3-nautilus
fi

echo 'Installing the Packet top-bar extension…'
mkdir -p "$EXT_DIR"
cp "$ROOT/gnome-extension/$UUID/metadata.json" "$ROOT/gnome-extension/$UUID/extension.js" "$EXT_DIR/"
install -m 0644 "$PACKET_NAUTILUS_PLUGIN" "$NAUTILUS_EXT_DIR/packet_nautilus.py"
echo 'Installed Packet’s Nautilus context-menu plugin.'

if command -v gnome-extensions >/dev/null 2>&1 && gnome-extensions enable "$UUID"; then
    echo 'Packet extension enabled.'
else
    echo 'GNOME has not loaded the new extension yet.'
    echo 'Sign out and back in, then run: gnome-extensions enable quick-share@local'
fi

echo 'Launching Packet…'
flatpak run io.github.nozwock.Packet >/dev/null 2>&1 &

echo 'Packet should now be open.'
echo 'Use the Packet top-bar icon to reopen Packet. In Files, right-click a file and choose “Send with Packet”.'
if pgrep -x nautilus >/dev/null 2>&1; then
    echo 'Files was already open; close and reopen Files to load the new menu item.'
else
    echo 'The “Send with Packet” action will appear the next time you open Files.'
fi
