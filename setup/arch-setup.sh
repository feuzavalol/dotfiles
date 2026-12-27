#!/usr/bin/env bash
set -euo pipefail

# --- System update ---
sudo pacman -Syu --noconfirm

# --- Core packages (official repos) ---
# base-devel is needed for building AUR packages
sudo pacman -S --needed --noconfirm \
    base-devel git curl \
    vlc obsidian librewolf rofi papirus-icon-theme \
    obs-studio inkscape \
    texlive-meta \
    uv zoxide ripgrep tree bat yay fzf \
    zsh neovim tailscale yay ttf-jetbrains-mono dbeaver \
    discord \
    cups 

yay -S visual-studio-code-bin localsend jetbrains-toolbox

sudo systemctl enable --now cups # Used to be able to print things - more work is required later:
# you need to add the printer manually
sudo systemctl enable --now tailscaled

# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

echo "Done. Restart your shell."
