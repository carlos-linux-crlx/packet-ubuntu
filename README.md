# Packet on Ubuntu

This adds a **Packet** shortcut to the Ubuntu GNOME top bar and a **Send with Packet** action to Files. Packet is an unofficial Linux client that implements part of Google's Quick Share protocol. Android devices can send to and receive from Packet over the same local Wi-Fi network. Packet currently uses the Wi-Fi LAN transport; Bluetooth must be enabled and the network must allow mDNS discovery.

## Install

From this folder, run:

```bash
./install.sh
```

The installer adds Flathub for your user, installs Packet and Nautilus' Python integration packages, grants Packet access to the Nautilus extensions folder, copies Packet's own Nautilus plugin from the installed Flatpak, and installs the top-bar extension. It uses `sudo` only for the Ubuntu package install. It also attempts to enable the extension and launch Packet. If GNOME has not discovered the new extension yet, sign out and back in, then run `gnome-extensions enable quick-share@local`.

## Use

- Click the Packet icon in the top bar and choose **Open Packet** to start Packet.
- In Files (Nautilus), right-click one or more files and choose **Send with Packet**. The installer installs Packet’s official context-menu plugin; restart Files if it was already open during installation.
- Open Packet and keep it available to receive files from Android Quick Share.

The top-bar extension only launches Packet. The Files context-menu action uses Packet's official Nautilus plugin. Flatpak gives Packet access to Downloads by default. For files in another folder, grant Packet read access to that specific folder in Flatseal, or run `flatpak override --user --filesystem=/path/to/folder:ro io.github.nozwock.Packet`. Packet's Quick Share support is partial and currently requires Bluetooth enabled, Wi-Fi on the same network, and mDNS discovery permitted by that network. If Android cannot find Ubuntu, check local network isolation and firewall rules.

## Remove

Run `./uninstall-extension.sh` to remove the top-bar shortcut and Packet context-menu plugin. To remove Packet separately:

```bash
flatpak uninstall --user io.github.nozwock.Packet
```

## License and attribution

The original integration code in this repository is licensed under the [MIT License](LICENSE). See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for source provenance and runtime dependencies. The Nautilus plugin copied from Packet remains under Packet’s GPL-3.0 license; the MIT license does not relicense that upstream file. The GNOME Shell part is GJS because extensions execute inside GNOME Shell; Packet itself provides the Rust implementation of Quick Share. The installer copies Packet's Nautilus plugin from the installed Packet Flatpak rather than embedding a copy in this project. The integration itself does not include or modify Packet's Rust protocol code.
