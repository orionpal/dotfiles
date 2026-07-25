#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

echo "Installing packages via apt..."
sudo apt-get update
sudo apt-get install -y kitty neovim tmux zsh python-is-python3

link_configs

if [[ "${XDG_CURRENT_DESKTOP:-}" == *GNOME* ]]; then
  setup_kitty_shortcut gnome
fi

echo "Linux setup complete."
