#!/bin/bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing yay if needed..."

if ! command -v yay &>/dev/null; then
  sudo pacman -S --needed git base-devel

  git clone https://aur.archlinux.org/yay.git /tmp/yay

  cd /tmp/yay
  makepkg -si --noconfirm
fi

echo "==> Installing packages..."

yay -S --needed --noconfirm $(cat "$DOTFILES_DIR/packages.txt")

echo "==> Enabling flathub..."

flatpak remote-add --if-not-exists flathub \
  https://flathub.org/repo/flathub.flatpakrepo

echo "==> Creating backups..."

mkdir -p "$HOME/.config-backup"

for dir in hypr waybar rofi swaync wlogout matugen fish kitty; do
  if [ -e "$HOME/.config/$dir" ]; then
    mv "$HOME/.config/$dir" "$HOME/.config-backup/" || true
  fi
done

echo "==> Creating symlinks..."

mkdir -p "$HOME/.config"
mkdir -p "$HOME/.local/bin"

ln -sf "$DOTFILES_DIR/.config/hypr" "$HOME/.config/"
ln -sf "$DOTFILES_DIR/.config/waybar" "$HOME/.config/"
ln -sf "$DOTFILES_DIR/.config/rofi" "$HOME/.config/"
ln -sf "$DOTFILES_DIR/.config/swaync" "$HOME/.config/"
ln -sf "$DOTFILES_DIR/.config/wlogout" "$HOME/.config/"
ln -sf "$DOTFILES_DIR/.config/matugen" "$HOME/.config/"
ln -sf "$DOTFILES_DIR/.config/fish" "$HOME/.config/"
ln -sf "$DOTFILES_DIR/.config/kitty" "$HOME/.config/"

ln -sf "$DOTFILES_DIR/.local/bin/walset" "$HOME/.local/bin/"
ln -sf "$DOTFILES_DIR/.local/bin/walset-backend" "$HOME/.local/bin/"

chmod +x "$HOME/.local/bin/walset"
chmod +x "$HOME/.local/bin/walset-backend"

echo "==> Setting themes..."

gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"

gsettings set org.gnome.desktop.interface cursor-theme "Bibata-Modern-Ice"

echo "==> Installing wallpapers..."

mkdir -p "$HOME/Pictures/Wallpapers"

cp -rn "$DOTFILES_DIR/wallpapers/"* "$HOME/Pictures/Wallpapers/" || true

echo "==> Done."

echo "Reboot recommended."
EOF
