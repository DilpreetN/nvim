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

# --- Fix VIM / VIMRUNTIME pollution from a coexisting Vim install ---
# Neovim honors $VIMRUNTIME (falls back to $VIM) when locating its own runtime.
# A leftover Vim install pointing these at itself makes Neovim source Vim9script
# it can't parse, and hides Neovim's own Lua stdlib (vim.uri, etc). See README
# Troubleshooting section.
echo ""
echo "Checking for stale VIM / VIMRUNTIME environment variables..."
NEEDS_ELEVATED_CLEANUP=0
for var in VIM VIMRUNTIME; do
    user_val=$(powershell.exe -NoProfile -Command "[Environment]::GetEnvironmentVariable('$var','User')" | tr -d '\r')
    machine_val=$(powershell.exe -NoProfile -Command "[Environment]::GetEnvironmentVariable('$var','Machine')" | tr -d '\r')

    if [ -n "$user_val" ]; then
        echo "  Removing user-scope $var (was: $user_val)"
        powershell.exe -NoProfile -Command "[Environment]::SetEnvironmentVariable('$var',\$null,'User')" >/dev/null
    fi

    if [ -n "$machine_val" ]; then
        echo "  WARNING: machine-scope $var is set (was: $machine_val) — needs an elevated shell to remove."
        echo "    Run in an elevated PowerShell: [Environment]::SetEnvironmentVariable('$var',\$null,'Machine')"
        NEEDS_ELEVATED_CLEANUP=1
    fi
done
unset VIM VIMRUNTIME

# --- Make 'vim' launch Neovim ---
NVIM_SHIM_DIR="$HOME/AppData/Local/nvim-bin"
echo ""
echo "Installing vim -> nvim shim in $NVIM_SHIM_DIR..."
mkdir -p "$NVIM_SHIM_DIR"
cat > "$NVIM_SHIM_DIR/vim.cmd" <<'EOF'
@echo off
nvim.exe %*
EOF

NVIM_SHIM_DIR_WIN=$(cygpath -w "$NVIM_SHIM_DIR")
powershell.exe -NoProfile -Command "
  \$dir = '$NVIM_SHIM_DIR_WIN'
  \$path = [Environment]::GetEnvironmentVariable('Path','User')
  if (-not (\$path -split ';' | Where-Object { \$_ -eq \$dir })) {
    [Environment]::SetEnvironmentVariable('Path', \"\$dir;\$path\", 'User')
    Write-Host '  Added' \$dir 'to user PATH'
  } else {
    Write-Host '  ' \$dir 'already on user PATH'
  }
" >/dev/null

# --- git-bash alias as a fallback (works even if Vim stays on PATH ahead of the shim) ---
BASHRC="$HOME/.bashrc"
if ! grep -qF "alias vim=nvim" "$BASHRC" 2>/dev/null; then
    echo "" >> "$BASHRC"
    echo "# Added by nvim setup.sh" >> "$BASHRC"
    echo "alias vim=nvim" >> "$BASHRC"
    echo "  Added 'alias vim=nvim' to $BASHRC"
else
    echo "  'alias vim=nvim' already in $BASHRC, skipping"
fi

# --- PowerShell alias as a fallback (same reasoning as the bash alias above) ---
powershell.exe -NoProfile -Command "
  \$profilePath = \$PROFILE.CurrentUserCurrentHost
  \$dir = Split-Path \$profilePath -Parent
  if (-not (Test-Path \$dir)) { New-Item -ItemType Directory -Path \$dir -Force | Out-Null }
  if (-not (Test-Path \$profilePath)) { New-Item -ItemType File -Path \$profilePath -Force | Out-Null }
  if (-not (Select-String -Path \$profilePath -Pattern '^Set-Alias vim nvim\$' -Quiet)) {
    Add-Content -Path \$profilePath -Value \"\`n# Added by nvim setup.sh\`nSet-Alias vim nvim\"
    Write-Host \"  Added 'Set-Alias vim nvim' to \$profilePath\"
  } else {
    Write-Host \"  'Set-Alias vim nvim' already in \$profilePath, skipping\"
  }
" >/dev/null

echo ""
echo "Done. Neovim is ready for airgapped use."
echo "If you encounter issues, run ./rollback.sh to restore the previous configuration."
echo ""
echo "Open a NEW shell for the PATH/alias changes to take effect."
if [ "$NEEDS_ELEVATED_CLEANUP" -eq 1 ]; then
    echo "ACTION NEEDED: run the elevated PowerShell command(s) above to finish removing machine-scope VIM/VIMRUNTIME."
fi
