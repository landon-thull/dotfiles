# History
HISTFILE="$HOME/.zhistroy"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Completion
autoload -Uz compinit && compinit

# Source config modules
for config in "$DOTFILES/zsh/aliases/"*.zsh(N); do
  source "$config"
done

for func in "$DOTFILES/zsh/functions/"*.zsh(N); do
  source "$func"
done

# Load Spaceship (from plugins)
if [[ -f "$DOTFILES/zsh/plugins/spaceship/spaceship.zsh" ]]; then
  source "$DOTFILES/zsh/plugins/spaceship/spaceship.zsh"
  
  # Load custom config (only if exists)
  [[ -f "$DOTFILES/zsh/spaceship.zsh" ]] && source "$DOTFILES/zsh/spaceship.zsh"
fi

