# ============================
# Basic Zsh Settings
# ============================

# Completion
autoload -Uz compinit
compinit

# ============================
# Environment
# ============================

export EDITOR="${EDITOR:-nvim}"
export PATH="$HOME/.local/bin:$PATH"

# nvm (Node version manager), if installed
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

# ============================
# History (zsh saves none by default)
# ============================

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

# Auto-start tmux for interactive shells (but not inside tmux already)
if command -v tmux >/dev/null 2>&1; then
  if [[ -o interactive ]] && [[ -z "$TMUX" ]]; then
    # Attach to "main" if it exists, otherwise create it
    tmux attach -t main || tmux new -s main
  fi
fi
