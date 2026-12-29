#!/usr/bin/env bash
set -euo pipefail

EDITION="prism"
for arg in "$@"; do
  case "$arg" in
    --air) EDITION="air" ;;
    --prism) EDITION="prism" ;;
    *)
      echo "Usage: $0 [--prism | --air]"
      exit 1
      ;;
  esac
done

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "Installing pi-macos-gnome (${EDITION} edition)..."

TARGET_USER="${SUDO_USER:-$USER}"
TARGET_HOME="$(eval echo "~$TARGET_USER")"
EXT_DIR="$TARGET_HOME/.local/share/gnome-shell/extensions"
BACKUP_DIR="$TARGET_HOME/.local/share/pi-macos-gnome-backup"

mkdir -p "$BACKUP_DIR"

backup_once() {
  local src="$1"
  local rel="${src#$TARGET_HOME/}"
  local dst="$BACKUP_DIR/$rel"
  if [ -f "$src" ] && [ ! -f "$dst" ]; then
    mkdir -p "$(dirname "$dst")"
    cp -a "$src" "$dst"
  fi
}

CC_EXT="$EXT_DIR/macos-control-center@keyunge.dev"
GM_EXT="$EXT_DIR/global-menu@unmade.space"
CK_EXT="$EXT_DIR/CustomizeClockOnLockScreen@pratap.fastmail.fm"

for f in \
  "$CC_EXT/extension.js" \
  "$CC_EXT/icons.js" \
  "$CC_EXT/spotlight.js" \
  "$CC_EXT/stylesheet.css" \
  "$GM_EXT/stylesheet.css" \
  "$CK_EXT/clock-split.js"; do
  backup_once "$f"
done

if [ -f "$REPO_DIR/scripts/check-unlock.py" ]; then
  sudo install -o root -g root -m 0755 "$REPO_DIR/scripts/check-unlock.py" /usr/local/bin/check-unlock.py
  echo "$TARGET_USER ALL=(root) NOPASSWD: /usr/local/bin/check-unlock.py" | sudo tee /etc/sudoers.d/check-unlock >/dev/null
  sudo chmod 0440 /etc/sudoers.d/check-unlock
fi

dconf load /org/gnome/shell/extensions/blur-my-shell/ < "$REPO_DIR/dconf/blur-my-shell.ini"
dconf load /org/gnome/shell/extensions/macos-control-center/glass/ < "$REPO_DIR/dconf/control-center-glass.ini"

if [ "$EDITION" = "air" ] && [ -f "$REPO_DIR/dconf/air.ini" ]; then
  dconf load / < "$REPO_DIR/dconf/air.ini"
  echo "Applied Air profile (4GB RAM tuning: live blur and animations disabled)."
fi

echo "Installed pi-macos-gnome (${EDITION}). Log out and sign back in to reload GNOME Shell."
