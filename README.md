# Directory Launcher

Fuzzy directory picker for the terminal, powered by [zoxide](https://github.com/ajeetdsouza/zoxide) + [fzf](https://github.com/junegunn/fzf).

Hit `Ctrl+P`, type a few characters to find your directory, and you're there.

## Install

```bash
git clone https://github.com/alfredwesterveld/directory-launcher.git && cd directory-launcher
chmod +x install.sh
./install.sh
```

## Usage

| Shortcut    | What it does                                               |
|-------------|------------------------------------------------------------|
| `Ctrl+P`    | Open fuzzy directory picker, cd into selection              |
| `pp`        | Same as Ctrl+P, typed as command                            |
| `z <query>` | Jump to directory (zoxide auto-learned)                    |
| `zi`        | Interactive directory picker (zoxide built-in)             |

Zoxide learns directories as you navigate — no manual config needed.

## Requirements

- macOS or Linux
- [Homebrew](https://brew.sh)
- zsh
