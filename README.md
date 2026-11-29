# HNXZL — Arch Linux / Hyprland

A lightweight glassmorphic Hyprland rice for Wayland.

## Install

```bash
git clone https://github.com/hnxzl/dotfiles.git
cd dotfiles
./install.sh
```

## Features

- Dwindle layout with smart splitting and pseudotiling
- Rofi launcher, emoji picker, clipboard history, and keybind cheatsheet
- Glassmorphic Waybar with dynamic Matugen colors
- SwayNC notification center and media controls (replaces Dunst for the session)
- Screenshot saving, clipboard history, and Satty annotation
- Hyprlock, Hypridle, and Pixie SDDM
- Right Alt function-key layer through keyd
- Thorium remains the default system browser

The running setup uses `hyprland.lua` as its active Hyprland config; the
`configs/keybinds.conf` file is retained for conf-mode setups. The Waybar,
SwayNC, and Hyprland visual styling is adapted from
[saatvik333/hyprland-dotfiles](https://github.com/saatvik333/hyprland-dotfiles);
the upstream repository is unmaintained, so its dependencies, autostart, and
keybindings are not installed. Personal keybindings and the cheatsheet remain
local.

## Keybinds

| Shortcut | Action |
|---|---|
| Super + Space | App launcher |
| Super + T | Kitty |
| Super + E | Dolphin |
| Super + W | Default browser |
| Super + C | VS Code |
| Super + V | Clipboard history |
| Super + Alt + V | Audio manager |
| Super + . | Emoji picker |
| Super + L | Lock |
| Super + Q | Close window |
| Super + D | Monocle |
| Super + F | True fullscreen |
| Super + I | Settings hub |
| Super + Alt + Space | Toggle floating |
| Super + P | Pin window |
| Super + Grave | Workspace overview |
| Super + J | Toggle split |
| Super + Shift + P | Pseudotile |
| Super + Shift + S | Screenshot |
| Super + / | Cheatsheet |
| Super + S | Scratchpad |
| Super + Alt + S | Move window to scratchpad |
| Super + N | SwayNC |
| Ctrl + Alt + Delete | Power menu |
| Super + Alt + T | Appearance and wallpaper sync |

## Packages

`hyprland`, `waybar`, `swaync`, `rofi`, `kitty`, `fish`, `dolphin`, `awww`,
`matugen`, `grim`, `slurp`, `satty`, `cliphist`, `wl-clipboard`, `brightnessctl`,
`pamixer`, `playerctl`, `pavucontrol`, `blueman`, `nwg-look`, `qt6ct`, `kvantum`,
`wlogout`, `hyprlock`, `hypridle`, `keyd`, `sddm`, `cmake`, `meson`, `cpio`,
`rofimoji`, `github-cli`, `power-profiles-daemon`, `cursor-bin`, and `antigravity`.

## NVIDIA

The core module installs NVIDIA DKMS and Wayland support, adds DRM modesetting
and framebuffer console parameters, updates the initramfs, and regenerates GRUB.
Reboot before relying on NVIDIA as the primary Wayland driver.

## Coding, gaming, and multimedia

The installer is modular: Core Desktop & NVIDIA, Coding & DevOps, and Gaming &
Multimedia. It prepares Flatpak/Flathub, Sober, Docker/KVM groups, MariaDB,
Valkey (Redis-compatible), Android tools, Flutter, Lutris, Filelight, ncdu, and
MPV NVDEC. Filelight is used instead of building QDirStat from AUR during the
main install. Docker and the database services start during installation; the
new group memberships take effect after logging in again.

Spotify uses the official launcher only. The installer intentionally does not
add ad-block or account-circumvention patches. Prism Launcher is used for
Minecraft instead of unofficial cracked launchers.
