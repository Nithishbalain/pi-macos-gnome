#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="$HOME/.local/share/pi-macos-gnome-backup"
if [ -d "$BACKUP_DIR" ]; then
  cp -af "$BACKUP_DIR/." "$HOME/"
  rm -rf "$BACKUP_DIR"
fi
sudo rm -f /usr/local/bin/check-unlock.py /etc/sudoers.d/check-unlock
echo "Restored backed-up files. Log out and sign back in to reload GNOME Shell."
