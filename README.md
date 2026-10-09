# dotfiles

Standardized terminal + editor setup, installed the same way across macOS, Linux, and Windows (WSL).

## Usage

```sh
./install.sh
```

Detects the current OS and runs the matching script in `scripts/`, which installs packages and symlinks configs from `config/` into place (existing files are backed up as `<file>.bak`).

## What gets set up

- **Terminal**: [kitty](https://sw.kovidgoyal.net/kitty/) — `config/kitty/kitty.conf`
- **Editor**: Neovim, with [lazy.nvim](https://github.com/folke/lazy.nvim) bootstrapped automatically — `config/nvim/` (dark colorscheme, line numbers)
- **Shell**: zsh — `config/zsh/.zshrc`
- **Multiplexer**: tmux — `config/tmux/tmux.conf`
- **Claude Code**: global conventions (directory/file-size limits) any agent should follow — `config/CLAUDE.md`, linked to `~/.claude/CLAUDE.md`

## Layout

```
scripts/    install.sh dispatches to the OS-specific script here (macos.sh / linux.sh / windows.sh), common.sh holds shared helpers
config/     one directory per tool, symlinked into ~/.config (or ~) by install
```
