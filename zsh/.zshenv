export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export DOTFILES="$HOME/.dotfiles"

# Add dotfiles bin to PATH
export PATH="$DOTFILES/bin:$PATH"

# Source all .zsh files in order
for file in "$DOTFILES/zsh"*.zsh(N); do
  source "$file"
done

