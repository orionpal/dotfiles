#!/usr/bin/env bash
set -euo pipefail

# Assumes WSL (Ubuntu/Debian-based) userland.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

echo "Installing packages via apt..."
sudo apt-get update
sudo apt-get install -y kitty neovim tmux zsh unzip

if ! has_cmd win32yank.exe; then
  echo "Installing win32yank for Windows<->WSL clipboard interop..."
  tmp_dir="$(mktemp -d)"
  curl -fsSL -o "$tmp_dir/win32yank.zip" \
    https://github.com/equalsraf/win32yank/releases/latest/download/win32yank-x64.zip
  unzip -o "$tmp_dir/win32yank.zip" -d "$tmp_dir"
  sudo mv "$tmp_dir/win32yank.exe" /usr/local/bin/
  rm -rf "$tmp_dir"
fi

link_configs

setup_kitty_shortcut windows

echo "Windows (WSL) setup complete."
