# Project Launcher

Fuzzy project picker for the terminal, powered by [zoxide](https://github.com/ajeetdsouza/zoxide) + [fzf](https://github.com/junegunn/fzf).

Hit `Ctrl+P`, type a few characters to find your project, pick an action — done.

## Install

```bash
git clone <this-repo> && cd <this-repo>
chmod +x install.sh
./install.sh
```

## Usage

| Shortcut    | What it does                                               |
|-------------|------------------------------------------------------------|
| `Ctrl+P`    | Open fuzzy project picker → select action |
| `pp`        | Same as Ctrl+P, typed as command                           |
| `z <query>` | Jump to directory (zoxide auto-learned)                    |
| `zi`        | Interactive directory picker (zoxide built-in)             |

Zoxide learns directories as you navigate — no manual config needed.

## Actions

After picking a project, you choose an action:

| Action   | What it does                                      |
|----------|---------------------------------------------------|
| `cd`     | Navigate to the directory (default if you cancel) |
| `claude` | Open [Claude Code](https://claude.ai/claude-code) in the project |
| `code`   | Open [VS Code](https://code.visualstudio.com) in the project |
| `zed`    | Open [Zed](https://zed.dev) in the project       |

## Requirements

- macOS or Linux
- [Homebrew](https://brew.sh)
- zsh
