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
  link "config/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
}

# Makes zsh the login shell. chsh only accepts shells listed in /etc/shells,
# which a package-manager zsh (e.g. Homebrew's) may be missing from.
set_default_shell_zsh() {
  local zsh_path
  zsh_path="$(command -v zsh)"

  if [[ "$(basename "${SHELL:-}")" == "zsh" ]]; then
    echo "zsh is already the default shell."
    return
  fi

  if ! grep -qxF "$zsh_path" /etc/shells; then
    echo "$zsh_path" | sudo tee -a /etc/shells >/dev/null
  fi

  echo "Setting default shell to $zsh_path (may ask for your password)..."
  chsh -s "$zsh_path"
  echo "Default shell is now zsh; open a new terminal for it to take effect."
}

# Sets Ctrl+Alt+T to open kitty, on the desktop environments that support it.
setup_kitty_shortcut() {
  case "$1" in
    gnome)
      gsettings set org.gnome.desktop.default-applications.terminal exec 'kitty'
      if has_cmd update-alternatives; then
        sudo update-alternatives --set x-terminal-emulator "$(command -v kitty)"
      fi
      echo "Ctrl+Alt+T will open kitty (GNOME's default terminal shortcut)."
      ;;
    macos)
      brew install skhd
      link "config/skhdrc" "$HOME/.config/skhd/skhdrc"
      brew services start skhd
      echo "Ctrl+Alt+T will open kitty via skhd, once you grant it Accessibility"
      echo "permission: System Settings > Privacy & Security > Accessibility > skhd."
      ;;
    windows)
      local start_menu
      start_menu="$(wslpath "$(powershell.exe -NoProfile -Command '[Environment]::GetFolderPath("StartMenu")' | tr -d '\r')")/Programs"
      powershell.exe -NoProfile -Command "
        \$ws = New-Object -ComObject WScript.Shell
        \$sc = \$ws.CreateShortcut('$(wslpath -w "$start_menu")\Kitty.lnk')
        # wslg.exe, unlike wsl.exe, opens no console window. It isn't on PATH and
        # doesn't support -e.
        \$sc.TargetPath = \"\$env:ProgramW6432\WSL\wslg.exe\"
        \$sc.Arguments = '--cd ~ -- kitty'
        \$sc.HotKey = 'CTRL+ALT+T'
        \$sc.Save()
      " >/dev/null
      echo "Ctrl+Alt+T will open kitty via a Start Menu shortcut (Windows may"
      echo "require you to run the shortcut once manually before the hotkey works)."
      ;;
  esac
}
