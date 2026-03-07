# Directory Launcher — zoxide + fzf powered directory picker
# Keybind: Ctrl+P opens fuzzy directory picker, cd's into selection
# Also available as `pp` command
#
# Depends on: brew install fzf zoxide

function _directory_pick() {
  local dir
  dir=$(zoxide query -i) || { zle redisplay 2>/dev/null; return; }
  [[ -z "$dir" ]] && { zle redisplay 2>/dev/null; return; }

  cd "$dir" || return

  if [[ -n "$WIDGET" ]]; then
    zle reset-prompt
    zle accept-line
  fi
}

# Standalone command
function pp() { _directory_pick; }

# ZLE widget + keybind
zle -N _directory_pick
bindkey '^P' _directory_pick
