#!/bin/bash
set -euo pipefail

# ==============================================================
#  RBBs Dotfiles Installer
#  One-command Hyprland + config reproduction for Arch Linux
# ==============================================================

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_FILE="$HOME/dotfiles-install.log"

red()   { echo -e "\033[31m$1\033[0m"; }
green() { echo -e "\033[32m$1\033[0m"; }
bold()  { echo -e "\033[1m$1\033[0m"; }

# ── Banner ──
echo ""
bold "  ╔══════════════════════════════════════╗"
bold "  ║      RBBs Hyprland Dotfiles          ║"
bold "  ╚══════════════════════════════════════╝"
echo ""

# ── Check Arch ──
if ! grep -q "Arch" /etc/os-release 2>/dev/null; then
    red "This installer is for Arch Linux only."
    exit 1
fi
green "[+] Arch Linux detected"

# ── Create user dirs ──
mkdir -p ~/.config ~/.local/bin ~/Pictures/wallpapers

# ── Install paru (AUR helper) ──
if ! command -v paru &>/dev/null; then
    bold "[~] Installing paru (AUR helper)..."
    sudo pacman -S --needed --noconfirm base-devel git
    cd /tmp
    git clone https://aur.archlinux.org/paru-bin.git
    cd paru-bin
    makepkg -si --noconfirm
    cd "$DOTFILES_DIR"
    green "[+] paru installed"
else
    green "[+] paru already installed"
fi

# ── Install official packages ──
if [ -f "$DOTFILES_DIR/pkglist.txt" ]; then
    bold "[~] Installing official packages..."
    sudo pacman -S --needed --noconfirm - < "$DOTFILES_DIR/pkglist.txt" 2>&1 | tee -a "$LOG_FILE"
    green "[+] Official packages done"
fi

# ── Install AUR packages ──
if [ -f "$DOTFILES_DIR/pkglist-aur.txt" ]; then
    bold "[~] Installing AUR packages..."
    paru -S --needed --noconfirm - < "$DOTFILES_DIR/pkglist-aur.txt" 2>&1 | tee -a "$LOG_FILE"
    green "[+] AUR packages done"
fi

# ── Symlink dotfiles (stow-style) ──
bold "[~] Symlinking config files..."
cd "$DOTFILES_DIR"

# Backup existing configs
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d%H%M%S)"
if [ -d "$DOTFILES_DIR/home/.config" ]; then
    find home/.config -mindepth 1 -maxdepth 1 | while read src; do
        name=$(basename "$src")
        target="$HOME/.config/$name"
        # Backup if real dir (not symlink)
        if [ -e "$target" ] && [ ! -L "$target" ]; then
            mkdir -p "$BACKUP_DIR/.config"
            mv "$target" "$BACKUP_DIR/.config/" 2>/dev/null || true
        fi
        rm -rf "$target" 2>/dev/null || true
        ln -sf "$DOTFILES_DIR/$src" "$target"
        echo "  -> $name"
    done
fi

# Symlink home dotfiles
find home -mindepth 1 -maxdepth 1 -name ".*" | while read src; do
    name=$(basename "$src")
    target="$HOME/$name"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        mv "$target" "$BACKUP_DIR/" 2>/dev/null || true
    fi
    rm -f "$target" 2>/dev/null || true
    ln -sf "$DOTFILES_DIR/$src" "$target"
    echo "  -> $name"
done

# Symlink scripts
if [ -d "$DOTFILES_DIR/home/.local/bin" ]; then
    find home/.local/bin -type f | while read src; do
        name=$(basename "$src")
        target="$HOME/.local/bin/$name"
        ln -sf "$DOTFILES_DIR/$src" "$target"
        chmod +x "$target" 2>/dev/null || true
    done
    echo "  -> .local/bin/*"
fi

cd ~
[ -n "$BACKUP_DIR" ] && [ "$(ls -A "$BACKUP_DIR" 2>/dev/null)" ] && \
    echo "  Backups saved to $BACKUP_DIR" || \
    rm -rf "$BACKUP_DIR" 2>/dev/null

green "[+] Configs symlinked"

# ── Copy SDDM config ──
if [ -f "$DOTFILES_DIR/etc/sddm.conf" ]; then
    bold "[~] Setting up SDDM..."
    sudo cp "$DOTFILES_DIR/etc/sddm.conf" /etc/sddm.conf
    green "[+] SDDM config applied"
fi

# ── Enable SDDM ──
if systemctl is-enabled sddm &>/dev/null; then
    green "[+] SDDM already enabled"
else
    bold "[~] Enabling SDDM..."
    sudo systemctl enable sddm
    green "[+] SDDM enabled"
fi

# ── Install pixie-sddm theme (if not already) ──
if [ ! -d /usr/share/sddm/themes/pixie ]; then
    bold "[~] Installing pixie-sddm theme..."
    cd /tmp
    rm -rf pixie-sddm 2>/dev/null
    git clone https://github.com/xCaptaiN09/pixie-sddm.git
    cd pixie-sddm
    sudo ./install.sh
    cd "$DOTFILES_DIR"
    green "[+] pixie-sddm installed"
else
    green "[+] pixie-sddm already installed"
fi

# ── Finish ──
echo ""
bold "  ╔══════════════════════════════════════╗"
bold "  ║     Installation complete!           ║"
bold "  ║     Reboot to see the changes.       ║"
bold "  ╚══════════════════════════════════════╝"
echo ""
green "  Next steps:"
echo "  1. Place wallpapers in ~/Pictures/wallpapers/"
echo "  2. Pick one: Super + W"
echo "  3. Reboot:   sudo reboot"
echo ""
green "  Enjoy your Hyprland setup!"
echo ""
