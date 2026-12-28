# pi‑macos‑gnome — macOS‑style GNOME for Raspberry Pi 5

> **Early Beta** — just starting out, expect rough edges and frequent changes.

![Desktop](screenshots/desktop.png)

![Lock Screen](screenshots/lockscreen.png)

## pi‑macos‑gnome transforms a standard Ubuntu GNOME desktop on the Raspberry Pi 5 into a clean, polished, macOS‑inspired environment.
It replaces the default Ubuntu look with redesigned menus, docks, icons, and layout choices to create a simple, elegant macOS‑like experience.

## This project is currently Early Beta (v0.1) and focused on stability and simplicity rather than animations or advanced effects.

## What This Project Does
pi‑macos‑gnome applies a full macOS‑style visual overhaul to Ubuntu GNOME on Raspberry Pi 5:

Replaces the default GNOME dock with a macOS‑like dock

Applies macOS‑style menu bar layout

Installs macOS‑inspired icons

Adjusts GNOME settings to match macOS behavior

Provides a pre‑built image you can flash directly to your Pi 5

Offers a terminal‑based setup for users who prefer manual installation

The goal is to make “boring Ubuntu” look clean, polished, and familiar — without requiring users to configure everything themselves.





- **Storage:** 16GB storage minimum
- **Memory:** 8GB RAM minimum
- **Default login:** `pi` / `raspberry` (change it after first boot with `passwd`)

## Included Features

- Spotlight-style quick search
- Glass Control Center toggles
- Dock, top bar, icons, and lock screen

## Download & Flash

1. Download every `macos27-pi5.img.zst.part-*` file and `SHA256SUMS.txt` from the **Releases** tab.
2. Join the parts:
   ```bash
   cat macos27-pi5.img.zst.part-* > macos27-pi5.img.zst
   ```
3. Verify the checksums and decompress:
   ```bash
   sha256sum -c SHA256SUMS.txt
   zstd -d macos27-pi5.img.zst
   ```
4. In Raspberry Pi Imager (**Edit Settings**), set username `pi` and your own password, then flash `macos27-pi5.img` onto a 16GB+ microSD card, NVMe SSD, or USB drive using Raspberry Pi Imager (**Use custom**) or Balena Etcher.
