#!/bin/sh
# Source this file to add nvim to PATH:
#   bash/zsh: source /path/to/env.sh
#   Or add to ~/.bashrc / ~/.zshrc

NVIM_BIN="$HOME/.local/nvim-portable/nvim-bin/bin"

case ":$PATH:" in
  *":$NVIM_BIN:"*) ;;
  *) export PATH="$NVIM_BIN:$PATH" ;;
esac

# Persist to .zshrc if not already there
ZSHRC="$HOME/.zshrc"
EXPORT_LINE="export PATH=\"$NVIM_BIN:\$PATH\""

if ! grep -qF "$NVIM_BIN" "$ZSHRC" 2>/dev/null; then
  echo "" >> "$ZSHRC"
  echo "# Added by nvim env.sh" >> "$ZSHRC"
  echo "$EXPORT_LINE" >> "$ZSHRC"
  echo "Added nvim to $ZSHRC"
else
  echo "nvim already in $ZSHRC, skipping"
fi
