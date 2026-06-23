#!/usr/bin/env sh
# Link this nvim config into ~/.config/nvim via GNU stow.
# Self-contained: works whether this repo is a standalone clone or a
# submodule of the dotfiles repo. Idempotent.
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.config/nvim"

# lazy.nvim lives in vendor/ as a submodule
git -C "$DIR" submodule update --init --recursive

# Migration: old symlink.sh linked ~/.config/nvim as one absolute symlink.
# Stow uses relative links, so an absolute symlink here is the old style — drop it.
if [ -L "$TARGET" ]; then
    case "$(readlink "$TARGET")" in /*) rm -f "$TARGET" ;; esac
fi

mkdir -p "$TARGET"
# Package = this dir; stow links its config entries into ~/.config/nvim.
# Repo machinery (setup.sh, CI, flake, etc.) is skipped via .stow-local-ignore.
stow -d "$(dirname "$DIR")" -t "$TARGET" "$(basename "$DIR")"
echo "nvim -> $TARGET"
