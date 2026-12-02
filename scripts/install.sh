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
