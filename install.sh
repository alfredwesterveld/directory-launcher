#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing dependencies..."
brew install fzf zoxide

echo "==> Cleaning up old project-launcher installation..."
rm -f ~/.zsh_functions/project-launcher.zsh
if [[ -f ~/.zshrc ]]; then
  sed -i '' '/^# project-launcher$/,/^$/d' ~/.zshrc
  echo "  Removed old project-launcher entries from ~/.zshrc"
fi

echo "==> Linking zsh_functions..."
mkdir -p ~/.zsh_functions
ln -sf "$(pwd)/zsh_functions/directory-launcher.zsh" ~/.zsh_functions/directory-launcher.zsh

echo "==> Adding shell integration to .zshrc..."
MARKER="# directory-launcher"
if ! grep -q "$MARKER" ~/.zshrc 2>/dev/null; then
  cat >> ~/.zshrc << 'EOF'

# directory-launcher
source <(fzf --zsh)
eval "$(zoxide init zsh)"
[[ -f ~/.zsh_functions/directory-launcher.zsh ]] && source ~/.zsh_functions/directory-launcher.zsh
EOF
  echo "  Added to ~/.zshrc"
else
  echo "  Already in ~/.zshrc, skipping"
fi

echo "==> Done! Open a new terminal or run: source ~/.zshrc"
