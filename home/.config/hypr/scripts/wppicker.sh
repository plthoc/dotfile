#!/bin/bash

# === CONFIG ===
WALLPAPER_DIR="$HOME/Pictures/wallpapers"
SYMLINK_PATH="$HOME/.config/hypr/current_wallpaper"
PIXIE_BG="/usr/share/sddm/themes/pixie/assets/background.jpg"

cd "$WALLPAPER_DIR" || exit 1

# === handle spaces in filenames ===
IFS=$'\n'

# === ICON-PREVIEW SELECTION WITH ROFI, SORTED BY NEWEST ===
SELECTED_WALL=$(for a in $(ls -t *.jpg *.png *.gif *.jpeg 2>/dev/null); do echo -en "$a\0icon\x1f$a\n"; done | rofi -dmenu -p "")
[ -z "$SELECTED_WALL" ] && exit 1
SELECTED_PATH="$WALLPAPER_DIR/$SELECTED_WALL"

# === SET WALLPAPER (skip matugen, keep dark colors) ===
awww img "$SELECTED_PATH" --resize crop --transition-type fade

# === UPDATE SYMLINK (for hyprlock) ===
mkdir -p "$(dirname "$SYMLINK_PATH")"
ln -sf "$SELECTED_PATH" "$SYMLINK_PATH"

# === COPY TO SDDM PIXIE (if sudo available) ===
sudo cp "$SELECTED_PATH" "$PIXIE_BG" 2>/dev/null
