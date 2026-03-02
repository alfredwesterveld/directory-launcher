# Directory Launcher — zoxide + fzf powered directory picker
# Keybind: Ctrl+P opens fuzzy directory picker with action selection
# Also available as `pp` command
#
# Depends on: brew install fzf zoxide

function _project_pick() {
  local dir
  dir=$(zoxide query -i) || { zle redisplay 2>/dev/null; return; }
  [[ -z "$dir" ]] && { zle redisplay 2>/dev/null; return; }

  local action
  action=$(printf "cd\nclaude\ncode\nzed" | fzf --height=7 --reverse --border --prompt="Action > ") || action="cd"

  cd "$dir" || return

  case "$action" in
    claude) claude ;;
    code)   code . ;;
    zed)    zed . ;;
  esac

  if [[ -n "$WIDGET" ]]; then
    zle reset-prompt
    zle accept-line
  fi
}

# Standalone command
function pp() { _project_pick; }

# ZLE widget + keybind
zle -N _project_pick
bindkey '^P' _project_pick
