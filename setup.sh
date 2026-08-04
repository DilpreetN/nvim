#!/usr/bin/env bash
# Installs the nvim-portable-windows artifact on a native Windows machine (git-bash).
# Prerequisites: Neovim and Node.js must already be installed on the target.
set -euo pipefail

DEST_CONFIG="$HOME/AppData/Local/nvim"
DEST_DATA="$HOME/AppData/Local/nvim-data"
BACKUP_DIR="$HOME/.nvim_backups/backup_$(date +%Y%m%d_%H%M%S)"

# --- Backup existing install ---
echo "Creating backup in $BACKUP_DIR..."
mkdir -p "$BACKUP_DIR"

for dir in "$DEST_CONFIG" "$DEST_DATA"; do
    if [ -d "$dir" ]; then
        backup_name=$(basename "$dir")
        echo "  Backing up $dir → $BACKUP_DIR/$backup_name"
        mv "$dir" "$BACKUP_DIR/$backup_name"
    fi
done

echo "windows" > "$BACKUP_DIR/target_os"

# --- Install ---
if [ ! -d "nvim" ] || [ ! -d "nvim-data" ]; then
    echo "Error: 'nvim' and 'nvim-data' directories not found."
    echo "Run this script from the directory where the artifact was extracted."
    exit 1
fi

echo "Installing config to $DEST_CONFIG..."
mkdir -p "$(dirname "$DEST_CONFIG")"
cp -r nvim "$DEST_CONFIG"

echo "Installing plugins and LSPs to $DEST_DATA..."
mkdir -p "$(dirname "$DEST_DATA")"
cp -r nvim-data "$DEST_DATA"

echo ""
echo "Done. Neovim is ready for airgapped use."
echo "If you encounter issues, run ./rollback.sh to restore the previous configuration."
