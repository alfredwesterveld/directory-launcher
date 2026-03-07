#!/usr/bin/env bash
set -euo pipefail

echo "==> Checking dependencies..."
missing=()
command -v fzf  &>/dev/null || missing+=(fzf)
command -v zoxide &>/dev/null || missing+=(zoxide)
if (( ${#missing[@]} )); then
  echo "  Installing ${missing[*]}..."
  brew install "${missing[@]}"
else
  echo "  fzf and zoxide already installed"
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
