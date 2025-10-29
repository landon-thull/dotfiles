# Only runs on login shells

# Homebrew (macOS only)
if [[ "$OSTYPE" == "darwin"* ]] && command -v brew &>/dev/null; then
  eval "$(brew shellenv)"
fi

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
export NVM_DIR="$HOME/.nvm"

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

