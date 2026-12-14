import Gio from 'gi://Gio';
import St from 'gi://St';
import { Extension } from 'resource:///org/gnome/shell/extensions/extension.js';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';
import * as PanelMenu from 'resource:///org/gnome/shell/ui/panelMenu.js';
import * as PopupMenu from 'resource:///org/gnome/shell/ui/popupMenu.js';

export default class PacketExtension extends Extension {
    enable() {
        this._indicator = new PanelMenu.Button(0.0, 'Packet');
        const icon = new St.Icon({
            icon_name: 'document-send-symbolic',
            style_class: 'system-status-icon',
        });
        this._indicator.add_child(icon);

        const launchItem = new PopupMenu.PopupMenuItem('Open Packet');
        launchItem.connect('activate', () => this._openPacket());
        this._indicator.menu.addMenuItem(launchItem);

        this._indicator.menu.addMenuItem(new PopupMenu.PopupSeparatorMenuItem());
        const filesItem = new PopupMenu.PopupMenuItem('Open Files');
        filesItem.connect('activate', () => this._openFilesHelp());
        this._indicator.menu.addMenuItem(filesItem);

        Main.panel.addToStatusArea(this.uuid, this._indicator);
    }

    _openPacket() {
        const app = Gio.DesktopAppInfo.new('io.github.nozwock.Packet.desktop');
        if (app) {
            app.launch([], null);
            return;
        }

        // Native package installs may use a different desktop-file location/name.
        try {
            Gio.Subprocess.new(['packet'], Gio.SubprocessFlags.NONE);
        } catch (error) {
            Main.notify('Packet', 'Packet is not installed. Run ./install.sh in the project folder.');
        }
    }

    _openFilesHelp() {
        const app = Gio.DesktopAppInfo.new('org.gnome.Nautilus.desktop');
        if (app)
            app.launch([], null);
        Main.notify('Packet', 'In Files, right-click one or more files and choose “Send with Packet”.');
    }

    disable() {
        this._indicator?.destroy();
        this._indicator = null;
    }
}
