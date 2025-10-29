#!/usr/bin/env bash
set -e

DOTFILES="$HOME/.dotfiles"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

echo "Installing dotfiles to $HOME..."

# Backup existing zsh config
mkdir -p "$BACKUP"
for file in .zshrc .zprofile .zshenv; do
  [ -f "$HOME/$file" ] && mv "$HOME/$file" "$BACKUP/"
done

# Create symlinks
ln -sf "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES/zsh/.zprofile" "$HOME/.zprofile"
ln -sf "$DOTFILES/zsh/.zshenv"    "$HOME/.zshenv"

# Install plugins
mkdir -p "$DOTFILES/zsh/plugins"
if [ ! -d "$DOTFILES/zsh/plugins/spaceship" ]; then
  git clone https://github.com/spaceship-prompt/spaceship-prompt.git \
    "$DOTFILES/zsh/plugins/spaceship" --depth=1
fi

# Make scripts executable
chmod +x "$DOTFILES/bin/"* 2>/dev/null || true

echo "Done! Run: exec zsh"

