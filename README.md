# RBBs Hyprland Dotfiles

Dark monochrome Arch Linux + Hyprland setup with Pixie SDDM, hyprlock, and waybar.

## Install

Fresh Arch Linux install? Run this:

```bash
sudo pacman -S --noconfirm git
git clone https://github.com/plthoc/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

Or one-liner:

```bash
bash <(curl -s https://raw.githubusercontent.com/plthoc/dotfiles/main/install.sh)
```

**What it does:**
- Installs all packages (official + AUR)
- Symlinks configs to `~/.config/`
- Installs Pixie SDDM theme
- Enables SDDM service

**After install:**
- Put wallpapers in `~/Pictures/wallpapers/`
- Pick a wallpaper: `Super + W`
- Reboot: `sudo reboot`

## Features

| Component | Tool |
|-----------|------|
| WM | Hyprland (Lua config) |
| Bar | Waybar (monochrome) |
| Launcher | Rofi (dark theme) |
| Terminal | Kitty |
| Login | SDDM + Pixie |
| Lock | hyprlock (Pixel-style) |
| Wallpapers | awww (swww fork) |
| Colors | Dark monochrome (black/grey/white) |

## Keybinds

| Key | Action |
|-----|--------|
| `Super + Return` | Terminal |
| `Super + D` | App launcher |
| `Super + W` | Wallpaper picker |
| `Super + L` | Lock screen |
| `Super + Q` | Close window |
| `Super + E` | File manager |

## Credits

- [Hyprland](https://hyprland.org/)
- [Pixie SDDM](https://github.com/xCaptaiN09/pixie-sddm)
- [awww](https://github.com/someone/awww) — Wayland wallpaper daemon
