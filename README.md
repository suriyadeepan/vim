# Neovim configuration

This repository contains my current Neovim configuration in `nvim/`. Older Vim
configurations and assets are kept in `archive/` for reference.

## Install

From a clone of this repository, run:

```sh
./scripts/install.sh
```

The installer backs up an existing `~/.config/nvim` before copying the current
configuration into place. It requires Neovim and a POSIX-compatible shell.
It also installs `fzf`, `fd`, and `ripgrep` via Homebrew (when available).
`junegunn/fzf` and `junegunn/fzf.vim` are vendored in this repo under
`nvim/pack/plugins/start/` as native Neovim packages (no plugin manager
needed); the installer copies them to `~/.config/nvim/pack/`.

## Features

- **Modular startup:** `init.vim` loads plugin, appearance, mapping, autocmd,
  and buffer line modules from `config/`. It also optionally sources personal
  Vim templates from `~/.vim/templates/templates.vim`.
- **Fuzzy file finder:** `<leader>f` runs fzf.vim's `:Files`, recursively
  listing the project tree under the cwd with `fd` (falling back to `rg`,
  then `find`) and fuzzy-matching any file path. No other `<leader>f*`
  mapping exists; `config/mappings.vim` refuses to bind if one appears.
- **Editing defaults:** filetype indentation, four-column tab stops, two-space
  indentation, expand tabs, backspace behavior, incremental search, and
  highlighted search results.
- **Appearance:** dark background, true color, line numbers, a compact
  filetype-aware status line, and the custom `relaxed` color scheme. The
  `relaxed-brighter` palette is included as an alternate color file.
- **Navigation and editing mappings:** space is the leader and semicolon the
  local leader; mappings cover window movement, splits, buffer navigation,
  save/quit, line and case changes, clipboard operations, scrolling, and
  insert-mode escape/autocomplete.
- **Interactive buffer line:** a custom tab line shows listed buffers and
  modified state. `<leader>b` opens a picker navigated with `h` and `l`, with
  `d` to close, Enter to select, and Esc or `q` to cancel.
- **Filetype helpers:** Python, shell, Vimscript, and AsciiDoc abbreviations,
  comments, run/reload shortcuts, and new-file helpers for `.gitignore`,
  `LICENSE`, `main.py`, and `train.py`.
- **Terminal and remote helpers:** terminal-mode mappings, SSH buffer keys,
  and task shortcuts for `.rsync` files.

See `nvim/config/` for the individual modules and `archive/` for previous
configurations.
