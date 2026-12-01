#!/usr/bin/env bash
set -euo pipefail

# Assumes WSL (Ubuntu/Debian-based) userland.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

echo "Installing packages via apt..."
sudo apt-get update
sudo apt-get install -y kitty tmux zsh unzip

# apt's neovim is too old for the LSP config (needs 0.11+), and snap needs systemd,
# which WSL often lacks -- so install the official release tarball into /opt.
if ! has_cmd nvim || ! nvim --headless "+lua os.exit(1 - vim.fn.has('nvim-0.11'))" +qa; then
  echo "Installing Neovim from the official release..."
  sudo apt-get remove -y neovim
  curl -fsSL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz \
    | sudo tar -xz -C /opt
  sudo ln -sfn /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
fi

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
set_default_shell_zsh

setup_kitty_shortcut windows

echo "Windows (WSL) setup complete."
