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

# ============================
# Colors (matching Ubuntu's default bash look)
# ============================

# Prompt: bold green user@host, bold blue path, then $ (or # as root)
PROMPT='%B%F{green}%n@%m%f%b:%B%F{blue}%~%f%b%(!.#.$) '

# Colored ls/grep output. GNU ls (Linux) uses --color; BSD ls (macOS) uses -G.
if ls --color=auto / >/dev/null 2>&1; then
  command -v dircolors >/dev/null && eval "$(dircolors -b)"
  alias ls='ls --color=auto'
else
  alias ls='ls -G'
fi
alias grep='grep --color=auto'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"  # color tab-completion menus too

# Auto-start tmux for interactive shells (but not inside tmux already)
if command -v tmux >/dev/null 2>&1; then
  if [[ -o interactive ]] && [[ -z "$TMUX" ]]; then
    # Fresh session per terminal, removed when the terminal closes or detaches.
    # For a session that persists, run: tmux new -A -s main
    tmux new-session \; set-option destroy-unattached on
  fi
fi
