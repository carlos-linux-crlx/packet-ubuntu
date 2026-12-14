# Third-party code and components

The original integration code in this repository is licensed under MIT (see [LICENSE](LICENSE)). That license applies only to files authored for this project. It does not change the license of separately installed runtime dependencies or the upstream Packet Nautilus plugin copied by the installer.

## Source code provenance

The GNOME Shell extension and shell scripts in this project were written for this integration. No third-party source files or code snippets are vendored in this repository.

The GNOME Shell extension uses the public GNOME Shell/GJS extension APIs at runtime. It is intentionally written in JavaScript because GNOME Shell loads extensions as GJS modules; a Rust binary cannot replace the in-process Shell extension.

## AI assistance

AI assistance (ChatGPT) was used to generate portions of the original integration code from the project maintainer's requirements. No separate AI-generated-code license is being applied. OpenAI's current Terms state that, as between the user and OpenAI and to the extent permitted by law, the user owns the Output; they also say not to represent AI output as human-generated: <https://openai.com/policies/terms-of-use/>. The MIT license covers this project's original code only to the extent rights are available; copyrightability of AI-assisted material depends on applicable law and human contribution. The U.S. Copyright Office describes this as a case-specific human-authorship question: <https://www.copyright.gov/ai/>.

## Runtime dependencies

- **Packet** (`io.github.nozwock.Packet`) is a separately installed application from Flathub. Packet is an unofficial, partial implementation of Google's Quick Share protocol for Linux. It is licensed under GPL-3.0 by its upstream project: <https://github.com/nozwock/packet>.
- **Packet's Nautilus plugin** is copied by `install.sh` from the locally installed Packet Flatpak at `files/share/packet/plugins/packet_nautilus.py` into the user's Nautilus extensions directory. The plugin is part of Packet, licensed under GPL-3.0, and remains outside this repository; the upstream project is <https://github.com/nozwock/packet> and the installed file is named `packet_nautilus.py` (its package path may change between releases).
- **GNOME Shell, GJS, Nautilus, Flatpak, and Python Nautilus bindings** are system/runtime dependencies. They are not vendored here.

## Protocol and branding

“Quick Share” is Google's product name. This project is an independent community integration and is not affiliated with or endorsed by Google. Packet's upstream documentation describes its implementation and current transport requirements: <https://github.com/nozwock/packet#readme>.
