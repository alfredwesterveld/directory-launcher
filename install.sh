#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing dependencies..."
brew install fzf zoxide

echo "==> Linking zsh_functions..."
mkdir -p ~/.zsh_functions
ln -sf "$(pwd)/zsh_functions/project-launcher.zsh" ~/.zsh_functions/project-launcher.zsh

echo "==> Adding shell integration to .zshrc..."
MARKER="# project-launcher"
if ! grep -q "$MARKER" ~/.zshrc 2>/dev/null; then
  cat >> ~/.zshrc << 'EOF'

# project-launcher
source <(fzf --zsh)
eval "$(zoxide init zsh)"
[[ -f ~/.zsh_functions/project-launcher.zsh ]] && source ~/.zsh_functions/project-launcher.zsh
EOF
  echo "  Added to ~/.zshrc"
else
  echo "  Already in ~/.zshrc, skipping"
fi

echo "==> Done! Open a new terminal or run: source ~/.zshrc"
