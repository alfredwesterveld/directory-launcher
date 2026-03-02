# Directory Launcher

Fuzzy directory picker for the terminal, powered by [zoxide](https://github.com/ajeetdsouza/zoxide) + [fzf](https://github.com/junegunn/fzf).

Hit `Ctrl+P`, type a few characters to find your directory, pick an action — done.

## Install

```bash
git clone https://github.com/alfredwesterveld/directory-launcher.git && cd directory-launcher
chmod +x install.sh
./install.sh
```

## Usage

| Shortcut    | What it does                                               |
|-------------|------------------------------------------------------------|
| `Ctrl+P`    | Open fuzzy directory picker → select action |
| `pp`        | Same as Ctrl+P, typed as command                            |
| `z <query>` | Jump to directory (zoxide auto-learned)                    |
| `zi`        | Interactive directory picker (zoxide built-in)             |

Zoxide learns directories as you navigate — no manual config needed.

## Actions

After picking a directory, you choose an action:

| Action   | What it does                                      |
|----------|---------------------------------------------------|
| `cd`     | Navigate to the directory (default if you cancel) |
| `claude` | Open [Claude Code](https://claude.ai/claude-code) in the directory |
| `code`   | Open [VS Code](https://code.visualstudio.com) in the directory |
| `zed`    | Open [Zed](https://zed.dev) in the directory     |

## Requirements

- macOS or Linux
- [Homebrew](https://brew.sh)
- zsh
