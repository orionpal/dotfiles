#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

has_cmd() {
  command -v "$1" >/dev/null 2>&1
}

# link <source-in-repo> <destination>
# Backs up an existing non-symlink at destination, then symlinks source -> destination.
link() {
  local src="$REPO_ROOT/$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [[ -e "$dest" && ! -L "$dest" ]]; then
    echo "Backing up existing $dest -> $dest.bak"
    mv "$dest" "$dest.bak"
  fi

  ln -sfn "$src" "$dest"
  echo "Linked $dest -> $src"
}

link_configs() {
  link "config/kitty" "$HOME/.config/kitty"
  link "config/nvim" "$HOME/.config/nvim"
  link "config/tmux/tmux.conf" "$HOME/.config/tmux/tmux.conf"
  link "config/zsh/.zshrc" "$HOME/.zshrc"
}
