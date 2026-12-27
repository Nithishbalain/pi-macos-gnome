# Macos 27 for raspberry pi 5

- **Storage:** 16GB storage minimum
- **Memory:** 8GB RAM minimum

## Download & Flash

1. Download every `macos27-pi5.img.xz.part-*` file and `SHA256SUMS.txt` from the **Releases** tab.
2. Join the parts and verify the checksum:
   ```bash
   cat macos27-pi5.img.xz.part-* > macos27-pi5.img.xz
   sha256sum -c SHA256SUMS.txt
   ```
3. Flash `macos27-pi5.img.xz` directly onto a 16GB+ microSD card, NVMe SSD, or USB drive using Raspberry Pi Imager (Use custom) or Balena Etcher.
