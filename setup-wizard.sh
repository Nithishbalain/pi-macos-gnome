#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Detect Raspberry Pi model + RAM
PI_MODEL="Unknown device"
if [ -r /proc/device-tree/model ]; then
  PI_MODEL="$(tr -d '\0' < /proc/device-tree/model)"
fi
RAM_KB="$(awk '/MemTotal/ {print $2}' /proc/meminfo)"
RAM_GB=$(( (RAM_KB + 524288) / 1048576 ))

if [ "$RAM_GB" -ge 7 ]; then
  DEFAULT_EDITION="prism"
else
  DEFAULT_EDITION="air"
fi

echo "=== pi-macos-gnome Setup Wizard ==="
echo "Detected hardware: ${PI_MODEL} (~${RAM_GB} GB RAM)"
echo

# 2. Ask which edition to install (Prism / Air)
if command -v whiptail >/dev/null 2>&1; then
  CHOICE=$(whiptail --title "pi-macos-gnome Setup Wizard" \
    --default-item "$DEFAULT_EDITION" \
    --menu "Detected: ${PI_MODEL} (~${RAM_GB} GB RAM)\nChoose an edition to install:" 14 68 2 \
    "prism" "Prism (8GB+ RAM) - Full liquid-glass blur and animations" \
    "air"   "Air (4GB RAM)    - Lightweight, live blur and animations off" \
    3>&1 1>&2 2>&3) || exit 1
else
  echo "1) prism - Full liquid-glass blur and animations (8GB+ RAM)"
  echo "2) air   - Lightweight, live blur and animations off (4GB RAM)"
  read -r -p "Select edition [default: ${DEFAULT_EDITION}]: " INPUT
  case "${INPUT:-$DEFAULT_EDITION}" in
    1|prism|Prism) CHOICE="prism" ;;
    2|air|Air)     CHOICE="air" ;;
    *)
      echo "Invalid choice: ${INPUT}"
      exit 1
      ;;
  esac
fi

echo "Selected edition: ${CHOICE}"

# 3. Apply the correct preset via install.sh
bash "${REPO_DIR}/install.sh" "--${CHOICE}"

# 4. Apply icons (uses installed WhiteSur/liquid-glass icon theme if present)
if command -v gsettings >/dev/null 2>&1; then
  for ICON_THEME in "liquid-glass-icons" "WhiteSur-dark" "WhiteSur"; do
    if [ -d "/usr/share/icons/${ICON_THEME}" ] || [ -d "${HOME}/.local/share/icons/${ICON_THEME}" ]; then
      gsettings set org.gnome.desktop.interface icon-theme "${ICON_THEME}" || true
      echo "Applied icon theme: ${ICON_THEME}"
      break
    fi
  done
fi

# 5. Enable GNOME extensions
if command -v gnome-extensions >/dev/null 2>&1; then
  EXTENSIONS=(
    "blur-my-shell@aunetx"
    "macos-control-center@keyunge.dev"
    "global-menu@unmade.space"
    "CustomizeClockOnLockScreen@pratap.fastmail.fm"
  )
  for EXT in "${EXTENSIONS[@]}"; do
    if gnome-extensions list 2>/dev/null | grep -qx "${EXT}"; then
      gnome-extensions enable "${EXT}" || true
      echo "Enabled extension: ${EXT}"
    fi
  done
fi

# 6. Check GPU memory split
BOOT_CFG=""
for CFG in /boot/firmware/config.txt /boot/config.txt; do
  [ -f "$CFG" ] && BOOT_CFG="$CFG" && break
done

echo
if echo "$PI_MODEL" | grep -qi "Raspberry Pi 5"; then
  echo "GPU memory check: Pi 5 manages graphics memory dynamically (no fixed gpu_mem split needed)."
elif [ -n "$BOOT_CFG" ] && grep -Eq '^\s*gpu_mem=' "$BOOT_CFG"; then
  echo "GPU memory check: $(grep -E '^\s*gpu_mem=' "$BOOT_CFG" | tail -n 1) (in ${BOOT_CFG})"
else
  echo "GPU memory check: using firmware default (if using a Pi 4 or older, gpu_mem=128 or higher is recommended)."
fi

# 7. Recommend Wayland
SESSION_TYPE="${XDG_SESSION_TYPE:-unknown}"
if [ "$SESSION_TYPE" = "wayland" ]; then
  echo "Display session: Wayland detected (recommended)."
else
  echo "Display session: '${SESSION_TYPE}' detected — Wayland is recommended for blur, dock, and lock screen effects."
fi

# 8. Reboot when finished
echo
read -r -p "Setup complete. Reboot now to apply all changes? [y/N]: " DO_REBOOT
if [[ "${DO_REBOOT:-N}" =~ ^[Yy]$ ]]; then
  sudo reboot
else
  echo "Skipping reboot. Run 'sudo reboot' when you are ready."
fi
