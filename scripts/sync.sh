#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
source_dir="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
target_dir="$repo_dir/nvim"

if [ ! -f "$source_dir/init.vim" ]; then
    printf 'Neovim config not found at %s\n' "$source_dir" >&2
    exit 1
fi

if [ ! -d "$target_dir" ]; then
    printf 'Repository config directory not found at %s\n' "$target_dir" >&2
    exit 1
fi

cp -R "$source_dir"/. "$target_dir"/
printf 'Synced Neovim configuration from %s to %s\n' "$source_dir" "$target_dir"
