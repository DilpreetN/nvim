#!/usr/bin/env bash
# Restores the most recent backup created by setup.sh on native Windows (git-bash).
set -euo pipefail

BACKUP_ROOT="$HOME/.nvim_backups"
DEST_CONFIG="$HOME/AppData/Local/nvim"
DEST_DATA="$HOME/AppData/Local/nvim-data"

if [ ! -d "$BACKUP_ROOT" ]; then
    echo "No backups found in $BACKUP_ROOT"
    exit 1
fi

LATEST_BACKUP=$(ls -d "$BACKUP_ROOT"/backup_* 2>/dev/null | sort -r | head -n 1)

if [ -z "$LATEST_BACKUP" ]; then
    echo "No backup directories found."
    exit 1
fi

echo "Latest backup: $LATEST_BACKUP"
read -p "Rollback to this version? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Rollback cancelled."
    exit 1
fi

echo "Removing current installation..."
rm -rf "$DEST_CONFIG" "$DEST_DATA"

restore_dir() {
    local src_name=$1
    local dest=$2
    if [ -d "$LATEST_BACKUP/$src_name" ]; then
        echo "Restoring $src_name → $dest"
        mkdir -p "$(dirname "$dest")"
        mv "$LATEST_BACKUP/$src_name" "$dest"
    fi
}

restore_dir "nvim"      "$DEST_CONFIG"
restore_dir "nvim-data" "$DEST_DATA"

# Clean up the restored backup dir if now empty
if [ -z "$(ls -A "$LATEST_BACKUP" 2>/dev/null)" ]; then
    rmdir "$LATEST_BACKUP"
fi

echo "Rollback complete."
