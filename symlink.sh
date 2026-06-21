#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"  # always resolves to the script's directory
DEST_DIR="$HOME/.config/nvim"

# Remove existing config or symlink
if [ -d "$DEST_DIR" ] || [ -L "$DEST_DIR" ]; then
    echo "Removing existing config at $DEST_DIR"
    rm -rf "$DEST_DIR"
fi

mkdir -p "$HOME/.config"

# Symlink instead of copy — keeps it in sync with the repo
ln -sf "$SRC_DIR" "$DEST_DIR"
echo "Symlinked $DEST_DIR -> $SRC_DIR"

# Initialize submodules (lazy.nvim vendor)
git -C "$SRC_DIR" submodule update --init --recursive
echo "Submodules initialized"
