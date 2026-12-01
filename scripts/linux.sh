#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

echo "Installing packages via apt..."
sudo apt-get update
sudo apt-get install -y kitty tmux zsh python-is-python3

# apt's neovim is too old for the LSP config (needs 0.11+); use the snap instead.
# Remove the apt copy so it can't shadow /snap/bin/nvim on PATH.
sudo apt-get remove -y neovim
sudo snap install nvim --classic

link_configs
set_default_shell_zsh

if [[ "${XDG_CURRENT_DESKTOP:-}" == *GNOME* ]]; then
  setup_kitty_shortcut gnome
fi

echo "Linux setup complete."
