#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
source_dir="$repo_dir/nvim"
config_root="${XDG_CONFIG_HOME:-$HOME/.config}"
target_dir="$config_root/nvim"

if [ ! -f "$source_dir/init.vim" ]; then
    printf 'Neovim config not found at %s\n' "$source_dir" >&2
    exit 1
fi

mkdir -p "$config_root"
if [ -e "$target_dir" ] || [ -L "$target_dir" ]; then
    backup_dir="$config_root/nvim.backup.$(date +%Y%m%d%H%M%S)"
    if [ -e "$backup_dir" ] || [ -L "$backup_dir" ]; then
        printf 'Backup path already exists: %s\n' "$backup_dir" >&2
        exit 1
    fi
    mv "$target_dir" "$backup_dir"
    printf 'Existing configuration backed up to %s\n' "$backup_dir"
fi

cp -R "$source_dir" "$target_dir"
printf 'Installed Neovim configuration to %s\n' "$target_dir"

# fzf.vim prerequisites: fzf binary + a fast file lister (fd preferred, rg fallback).
if command -v brew >/dev/null 2>&1; then
    brew install fzf fd ripgrep || printf 'Warning: brew install failed; install fzf/fd manually\n' >&2
elif command -v fzf >/dev/null 2>&1 && { command -v fd >/dev/null 2>&1 || command -v rg >/dev/null 2>&1; }; then
    printf 'fzf + fd/rg already available\n'
else
    printf 'Warning: install fzf and fd (or ripgrep) for <leader>f (:Files)\n' >&2
fi

# fzf.vim as native packages (no plugin manager needed). Prefer the
# vendored copy shipped in this repo (nvim/pack/plugins/start/); only
# clone upstream if it is missing from the installed config.
if [ -f "$target_dir/pack/plugins/start/fzf.vim/plugin/fzf.vim" ]; then
    printf 'fzf.vim vendored at %s/pack/plugins/start/ (bind <leader>f to :Files)\n' "$target_dir"
else
    data_root="${XDG_DATA_HOME:-$HOME/.local/share}"
    plugin_root="$data_root/nvim/site/pack/plugins/start"
    mkdir -p "$plugin_root"
    for repo in junegunn/fzf junegunn/fzf.vim; do
        name=$(basename "$repo")
        if [ -d "$plugin_root/$name/.git" ]; then
            printf 'Updating %s\n' "$name"
            git -C "$plugin_root/$name" pull --ff-only || printf 'Warning: could not update %s\n' "$name" >&2
        elif [ -d "$plugin_root/$name" ]; then
            printf '%s already present at %s\n' "$name" "$plugin_root/$name"
        else
            printf 'Cloning %s\n' "$repo"
            git clone --depth 1 "https://github.com/$repo.git" "$plugin_root/$name" \
                || printf 'Warning: could not clone %s\n' "$repo" >&2
        fi
    done
    printf 'fzf.vim installed to %s (bind <leader>f to :Files)\n' "$plugin_root"
fi
