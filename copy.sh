#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$(pwd)"          # adjust to wherever your config lives in the repo
DEST_DIR="$HOME/.config/nvim"

if [ ! -d "$SRC_DIR" ]; then
    echo "Source directory $SRC_DIR not found!"
    exit 1
fi

# Backup existing config if present
if [ -d "$DEST_DIR" ] || [ -L "$DEST_DIR" ]; then
    BACKUP="$HOME/.config/nvim.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backing up existing config to $BACKUP"
    mv "$DEST_DIR" "$BACKUP"
fi

mkdir -p "$HOME/.config"

# Copy (or symlink) the config
cp -r "$SRC_DIR" "$DEST_DIR"
# Alternatively, to keep it in sync with your repo, use a symlink instead:
# ln -s "$SRC_DIR" "$DEST_DIR"

echo "Neovim config installed to $DEST_DIR"

# Optional: clean nvim cache/state/share for a fresh LazyVim install
rm -rf "$HOME/.local/share/nvim" "$HOME/.local/state/nvim" "$HOME/.cache/nvim"

echo "Cleaned old nvim cache/state/share directories"
echo "Run 'nvim' to let Lazy.nvim install plugins"
