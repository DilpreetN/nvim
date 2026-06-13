#!/usr/bin/env bash
set -euo pipefail

# --- Configuration ---
# You can set CI_PROJECT_URL and CI_JOB_ID or similar if you want to automate download.
# For now, it assumes you have the artifact or provides instructions.
ARTIFACT_NAME_BASE="nvim-portable"
BACKUP_DIR_BASE="$HOME/.nvim_backups/backup_$(date +%Y%m%d_%H%M%S)"

# --- OS Detection ---
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
IS_WSL=false
if [[ -f /proc/version ]] && grep -qi microsoft /proc/version; then
    IS_WSL=true
fi

case "$OS" in
    linux*)  TARGET_OS="linux" ;;
    darwin*) TARGET_OS="macos" ;;
    msys*|mingw*|cygwin*) TARGET_OS="windows" ;;
    *) echo "Unsupported OS: $OS"; exit 1 ;;
esac

if [ "$IS_WSL" = true ]; then
    echo "Running on WSL"
fi

ARTIFACT_FILE="${ARTIFACT_NAME_BASE}-${TARGET_OS}.tar.gz"

echo "Detected OS: $TARGET_OS"

# --- Backup Function ---
backup_existing() {
    echo "Creating backup in $BACKUP_DIR_BASE..."
    mkdir -p "$BACKUP_DIR_BASE"

    # Define directories to backup
    # For Unix-like systems. Windows (Git Bash/Mingw) usually maps $HOME/AppData/Local etc.
    # but Neovim usually follows XDG or standard Windows paths.
    # We'll use the standard Neovim paths.
    
    DIRS_TO_BACKUP=(
        "$HOME/.config/nvim"
        "$HOME/.local/share/nvim"
        "$HOME/.local/state/nvim"
        "$HOME/.cache/nvim"
    )

    if [[ "$TARGET_OS" == "windows" ]] && [[ "$IS_WSL" == "false" ]]; then
        # On Windows (native), Neovim uses %LOCALAPPDATA% and %USERPROFILE%\AppData\Local etc.
        # Git Bash often maps these.
        DIRS_TO_BACKUP=(
            "$HOME/AppData/Local/nvim"
            "$HOME/AppData/Local/nvim-data"
            "$HOME/AppData/Local/nvim-state"
            "$HOME/AppData/Local/nvim-cache"
        )
    fi

    for dir in "${DIRS_TO_BACKUP[@]}"; do
        if [ -d "$dir" ]; then
            # Map the directory to a fixed name for the backup folder
            # to remain compatible with rollback.sh
            case "$dir" in
                "$HOME/.config/nvim"|"$HOME/AppData/Local/nvim")
                    backup_name="nvim" ;;
                "$HOME/.local/share/nvim"|"$HOME/AppData/Local/nvim-data")
                    backup_name="nvim-data" ;;
                "$HOME/.local/state/nvim"|"$HOME/AppData/Local/nvim-state")
                    backup_name="nvim-state" ;;
                "$HOME/.cache/nvim"|"$HOME/AppData/Local/nvim-cache")
                    backup_name="nvim-cache" ;;
                *)
                    backup_name=$(basename "$dir") ;;
            esac

            echo "Backing up $dir to $BACKUP_DIR_BASE/$backup_name..."
            mv "$dir" "$BACKUP_DIR_BASE/$backup_name"
        fi
    done
    
    # Save the OS info for rollback
    echo "$TARGET_OS" > "$BACKUP_DIR_BASE/target_os"
}

# --- Install Function ---
install_artifact() {
    if [ ! -f "$ARTIFACT_FILE" ]; then
        echo "Error: Artifact $ARTIFACT_FILE not found in current directory."
        echo "Please download it from GitLab CI first."
        exit 1
    fi

    echo "Extracting $ARTIFACT_FILE..."
    mkdir -p tmp_nvim_install
    tar -xzf "$ARTIFACT_FILE" -C tmp_nvim_install

    # The artifact structure from .gitlab-ci.yml:
    # build/
    #   nvim-bin/
    #   nvim-config/
    #   nvim-data/
    #   nvim-state/
    
    # We want to move these to the standard locations
    if [[ "$TARGET_OS" == "windows" ]]; then
        DEST_CONFIG="$HOME/AppData/Local/nvim"
        DEST_DATA="$HOME/AppData/Local/nvim-data"
        DEST_STATE="$HOME/AppData/Local/nvim-state"
        # nvim-bin should probably go somewhere in PATH, but for now we follow the "portable" spirit
        # maybe install to a specific folder and provide a wrapper
        INSTALL_DIR="$HOME/.local/nvim-portable"
    else
        DEST_CONFIG="$HOME/.config/nvim"
        DEST_DATA="$HOME/.local/share/nvim"
        DEST_STATE="$HOME/.local/state/nvim"
        INSTALL_DIR="$HOME/.local/nvim-portable"
    fi

    echo "Installing to $INSTALL_DIR..."
    rm -rf "$INSTALL_DIR"
    mkdir -p "$INSTALL_DIR"
    
    cp -r tmp_nvim_install/build/* "$INSTALL_DIR/"

    # Create symlinks/copy to standard locations for the config/data/state
    # so Neovim finds them automatically if run normally, 
    # but the artifact is self-contained in $INSTALL_DIR.
    
    echo "Setting up standard paths..."
    mkdir -p "$(dirname "$DEST_CONFIG")"
    mkdir -p "$(dirname "$DEST_DATA")"
    mkdir -p "$(dirname "$DEST_STATE")"

    # Instead of just symlinking the whole thing, we link the specific parts
    if [[ "$TARGET_OS" == "windows" ]] && [[ "$IS_WSL" == "false" ]]; then
        # On Windows (native), we might want to copy instead of symlink if ln doesn't work well
        # but here we are in a bash script, so likely git bash.
        # For WSL, we should use symlinks as usual since it's Linux.
        cp -rf "$INSTALL_DIR/nvim-config/nvim" "$DEST_CONFIG"
        cp -rf "$INSTALL_DIR/nvim-data/nvim" "$DEST_DATA"
        cp -rf "$INSTALL_DIR/nvim-state/nvim" "$DEST_STATE"
    else
        ln -sfn "$INSTALL_DIR/nvim-config/nvim" "$DEST_CONFIG"
        ln -sfn "$INSTALL_DIR/nvim-data/nvim" "$DEST_DATA"
        ln -sfn "$INSTALL_DIR/nvim-state/nvim" "$DEST_STATE"
    fi

    rm -rf tmp_nvim_install
    
    echo "Installation complete!"
    echo "Neovim binary is at: $INSTALL_DIR/nvim-bin/bin/nvim"
    echo "You might want to add $INSTALL_DIR/nvim-bin/bin to your PATH."
}

# --- Main ---
backup_existing
install_artifact

for profile in "$HOME/.bashrc" "$HOME/.profile" "$HOME/.zshrc"; do
    if [ -f "$profile" ] && ! grep -q "NVIM_AIRGAPPED" "$profile"; then
        echo 'export NVIM_AIRGAPPED=1' >> "$profile"
        echo "Added NVIM_AIRGAPPED=1 to $profile"
    fi
done

echo "Done. If you encounter issues, run ./rollback.sh to restore previous configuration."
