# pi‑macos‑gnome — macOS‑style GNOME for Raspberry Pi 5

> **Early Beta** — just starting out, expect rough edges and frequent changes.

![Desktop](screenshots/desktop.png)

![Lock Screen](screenshots/lockscreen.png)

## pi‑macos‑gnome transforms a standard Ubuntu GNOME desktop on the Raspberry Pi 5 into a clean, polished, macOS‑inspired environment.
It replaces the default Ubuntu look with redesigned menus, docks, icons, and layout choices to create a simple, elegant macOS‑like experience.

## This project is currently Early Beta (v0.1) and focused on stability and simplicity rather than animations or advanced effects.

## What This Project Does


Replaces the default GNOME dock with a macOS‑like dock

Applies macOS‑style menu bar layout

Installs macOS‑inspired icons

Adjusts GNOME settings to match macOS behavior

A pre-built image is planned (temporarily unavailable while it is rebuilt)

Offers a terminal‑based setup for users who prefer manual installation

The goal is to make “boring Ubuntu” look clean, polished, and familiar — without requiring users to configure everything themselves.





- **Storage:** 16GB storage minimum
- **Memory:** 8GB RAM for Prism; Air targets 4GB (not yet tested)

## Included Features

- Spotlight-style quick search
- Glass Control Center toggles
- Dock, top bar, icons, and lock screen
## Editions: Prism vs. Air

| Edition | Recommended RAM | Visual Profile |
| :--- | :--- | :--- |
| **Prism** | **8GB+** | Full liquid-glass setup with live `blur-my-shell` blur and desktop animations |
| **Air** | **4GB** | Lightweight setup with live blur and animations turned off (`dconf/air.ini`) |

Pull and run either edition bundle using [ORAS](https://oras.land):
<p align="center">
  <img src="screenshots/ok%20now%20just%20make%20both%20pictures%20even.jpg" alt="Prism and Air Editions" width="540">
</p>

```bash
# Prism (8GB+ RAM)
oras pull ghcr.io/nithishbalain/pi-macos-gnome:v0.2-beta-prism
tar -xzf pi-macos-gnome-v0.2-beta-prism.tar.gz
cd pi-macos-gnome-v0.2-beta-prism && ./install.sh --prism

# Air (4GB RAM)
oras pull ghcr.io/nithishbalain/pi-macos-gnome:v0.2-beta-air
tar -xzf pi-macos-gnome-v0.2-beta-air.tar.gz
cd pi-macos-gnome-v0.2-beta-air && ./install.sh --air
```

> **Note on Air:** The **Air** edition has not been tested on a 4GB Raspberry Pi 5 yet as it is in beta v0.1. If you give it a try, your feedback on speed, visuals, or any bugs would be greatly appreciated—please share how it runs in **Issues** or **Discussions**. Thank you!

## Known Issues (Early Beta)

Because pi‑macos‑gnome is still in early beta, a few rough edges are expected. These are the current known issues:

### GNOME & Extensions
- blur‑my‑shell may stutter during heavy load on the Raspberry Pi 5, especially with Prism edition.
- GNOME extensions may disable themselves after system updates; a reboot usually restores them.
- Dock behavior may briefly glitch when switching between Wayland/X11 sessions or after extension reloads.

### Performance & Hardware
- First boot may take longer than expected while GNOME initializes presets and caches.
- 4GB Pi 5 performance is unverified for the Air edition; memory pressure may cause slowdowns.
- Live blur effects can spike CPU usage when multiple windows overlap or when dragging windows.

### Visual & Theming
- Some icons may not apply immediately until logout/login.
- Control Center blur may appear inconsistent depending on GPU memory split and Wayland session.
- Occasional flicker when opening the overview or switching workspaces on Prism edition.

### Miscellaneous
- Top bar menus can be slow the first few times they open after login (liquid glass). For speed, run `dconf write /org/gnome/shell/extensions/blur-my-shell/popup/blur false`.
- Lock screen blur may temporarily disable after GNOME updates until presets are reapplied.
- Spotlight search may lag during the first few uses while indexing finishes.


Again, as this is in beta, this is a work in progress, please let us know how it works out.

## Option 1: Disk Image

Temporarily unavailable while it is rebuilt. Use Option 2 for now.

## Option 2: Setup Wizard (Scripts & Presets Only)

Pull either `v0.2-beta` bundle from GitHub Packages using [ORAS](https://oras.land) (`v0.2-beta-prism` for 8GB+ RAM or `v0.2-beta-air` for 4GB RAM) and extract it:

```bash
# Prism (8GB+ RAM)
oras pull ghcr.io/nithishbalain/pi-macos-gnome:v0.2-beta-prism
tar -xzf pi-macos-gnome-v0.2-beta-prism.tar.gz
cd pi-macos-gnome-v0.2-beta-prism

# Or Air (4GB RAM)
oras pull ghcr.io/nithishbalain/pi-macos-gnome:v0.2-beta-air
tar -xzf pi-macos-gnome-v0.2-beta-air.tar.gz
cd pi-macos-gnome-v0.2-beta-air
```

Instead of picking flags manually, run `setup-wizard.sh` from inside the repo or extracted bundle folder. It detects your Raspberry Pi model and RAM, lets you choose **Prism** or **Air**, applies the matching preset and icon theme, enables the GNOME extensions, checks GPU memory and Wayland, and offers to reboot when finished:

```bash
chmod +x setup-wizard.sh
./setup-wizard.sh
```
