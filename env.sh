#!/bin/sh
# Source this file to add nvim to PATH:
#   bash/zsh: source /path/to/env.sh
#   Or add to ~/.bashrc / ~/.zshrc

NVIM_BIN="$HOME/.local/nvim-portable/nvim-bin/bin"

case ":$PATH:" in
  *":$NVIM_BIN:"*) ;;
  *) export PATH="$NVIM_BIN:$PATH" ;;
esac
