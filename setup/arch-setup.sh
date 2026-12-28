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
    fish neovim tailscale yay ttf-jetbrains-mono dbeaver \
    discord \
    cups 

yay -S visual-studio-code-bin localsend jetbrains-toolbox

# Enable tailscale
sudo systemctl enable --now tailscaled

# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Enable zoxide for fish and change the alias to cd directly
echo "zoxide init --cmd cd fish" > ~/.config/fish/config.fish

sudo systemctl enable --now cups # Used to be able to print things - more work is required later:
# you need to add the printer manually

echo "Done. Restart your shell."
