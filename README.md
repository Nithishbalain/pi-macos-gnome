# Macos 27 for raspberry pi 5

> **Early Beta** — just starting out, expect rough edges and frequent changes.

![Desktop](screenshots/desktop.png)

![Lock Screen](screenshots/lockscreen.png)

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
