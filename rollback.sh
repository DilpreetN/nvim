#!/usr/bin/env bash
set -euo pipefail

BACKUP_ROOT="$HOME/.nvim_backups"

if [ ! -d "$BACKUP_ROOT" ]; then
    echo "No backups found in $BACKUP_ROOT"
    exit 1
fi

# Find the latest backup
LATEST_BACKUP=$(ls -d "$BACKUP_ROOT"/backup_* 2>/dev/null | sort -r | head -n 1)

if [ -z "$LATEST_BACKUP" ]; then
    echo "No backup directories found."
    exit 1
fi

echo "Latest backup found: $LATEST_BACKUP"
read -p "Are you sure you want to rollback to this version? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Rollback cancelled."
    exit 1
fi

# Detect TARGET_OS from backup
if [ -f "$LATEST_BACKUP/target_os" ]; then
    TARGET_OS=$(cat "$LATEST_BACKUP/target_os")
fi

# Current OS detection (useful for IS_WSL detection)
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
IS_WSL=false
if [[ -f /proc/version ]] && grep -qi microsoft /proc/version; then
    IS_WSL=true
fi

if [ -z "${TARGET_OS:-}" ]; then
    # Fallback to current OS detection
    case "$OS" in
        linux*)  TARGET_OS="linux" ;;
        darwin*) TARGET_OS="macos" ;;
        msys*|mingw*|cygwin*) TARGET_OS="windows" ;;
        *) echo "Unsupported OS: $OS"; exit 1 ;;
    esac
fi

echo "Rollback target OS: $TARGET_OS"

# Define destination directories
if [[ "$TARGET_OS" == "windows" ]]; then
    DEST_CONFIG="$HOME/AppData/Local/nvim"
    DEST_DATA="$HOME/AppData/Local/nvim-data"
    DEST_STATE="$HOME/AppData/Local/nvim-state"
    DEST_CACHE="$HOME/AppData/Local/nvim-cache"
    INSTALL_DIR="$HOME/.local/nvim-portable"
else
    DEST_CONFIG="$HOME/.config/nvim"
    DEST_DATA="$HOME/.local/share/nvim"
    DEST_STATE="$HOME/.local/state/nvim"
    DEST_CACHE="$HOME/.cache/nvim"
    INSTALL_DIR="$HOME/.local/nvim-portable"
fi

# Remove current installation/links
echo "Removing current configuration and links..."
rm -rf "$DEST_CONFIG"
rm -rf "$DEST_DATA"
rm -rf "$DEST_STATE"
rm -rf "$DEST_CACHE"
rm -rf "$INSTALL_DIR"

# Restore from backup
restore_dir() {
    local src_name=$1
    local dest=$2
    if [ -d "$LATEST_BACKUP/$src_name" ]; then
        echo "Restoring $src_name to $dest..."
        mkdir -p "$(dirname "$dest")"
        mv "$LATEST_BACKUP/$src_name" "$dest"
    fi
}

restore_dir "nvim" "$DEST_CONFIG"
restore_dir "nvim-data" "$DEST_DATA"
restore_dir "nvim-state" "$DEST_STATE"
restore_dir "nvim-cache" "$DEST_CACHE"

# Cleanup backup folder if empty
if [ -z "$(ls -A "$LATEST_BACKUP")" ]; then
    rmdir "$LATEST_BACKUP"
fi

echo "Rollback complete!"
