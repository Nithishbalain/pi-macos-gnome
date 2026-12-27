# Macos 27 for raspberry pi 5

Lightweight macOS-inspired GNOME Shell patches and `dconf` presets tuned for Raspberry Pi (Ubuntu Desktop).

## Required upstream extensions

* `blur-my-shell@aunetx`
* `dash-to-dock@https://gmail.com`
* `global-menu@unmade.space`
* `macos-control-center@keyunge.dev`
* `CustomizeClockOnLockScreen@pratap.fastmail.fm`

## Install / Uninstall

```bash
./install.sh
./uninstall.sh
```

## Security note

`install.sh` installs `/usr/local/bin/check-unlock.py` owned by `root:root` (`0755`) and grants passwordless `sudo` strictly to that file in `/etc/sudoers.d/check-unlock` (`0440`). Keep `/usr/local/bin/check-unlock.py` non-writable by non-root users.
