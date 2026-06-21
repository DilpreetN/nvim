# Neovim Configuration

A customized Neovim configuration optimized for Rust, React, .NET, Angular, SQL, and more. This setup uses `lazy.nvim` for plugin management and supports both a standard Lua-based config and a NixVim-based setup.

## Setup (Direct git pull)

```sh
git submodule update --init --recursive
chmod +x symlink.sh && ./symlink.sh
```

Open `nvim` and run `:Lazy sync` to install plugins.

## 🚀 Plugins

### 📦 Plugin Manager
- **[lazy.nvim](https://github.com/folke/lazy.nvim)** - A modern plugin manager for Neovim.

### 🎨 UI & Aesthetics
- **[catppuccin](https://github.com/catppuccin/nvim)** - Soothing pastel theme (Mocha flavor).
- **[which-key.nvim](https://github.com/folke/which-key.nvim)** - Displays a popup with possible keybindings of the command you started typing.
- **[nvim-navic](https://github.com/SmiteshP/nvim-navic)** - Breadcrumbs navigation bar.
- **[fidget.nvim](https://github.com/j-hui/fidget.nvim)** - Standalone UI for LSP progress.
- **[nvim-ufo](https://github.com/kevinhwang91/nvim-ufo)** - Ultra fold object for better code folding.
- **[oil.nvim](https://github.com/stevearc/oil.nvim)** - File explorer that lets you edit your filesystem like a normal Neovim buffer.

### 🔍 Search & Navigation
- **[telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)** - Highly extendable fuzzy finder over lists.
- **[harpoon](https://github.com/ThePrimeagen/harpoon/tree/harpoon2)** - Quickly jump between frequently used files (Harpoon2).
- **[undotree](https://github.com/mbbill/undotree)** - Visualizes the undo history.

### 💻 LSP & Development
- **[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)** - Quickstart configurations for the Nvim LSP client.
- **[mason.nvim](https://github.com/williamboman/mason.nvim)** - Portable package manager for LSP servers, DAP servers, linters, and formatters.
- **[conform.nvim](https://github.com/stevearc/conform.nvim)** - Lightweight yet powerful formatter plugin.
- **[nvim-cmp](https://github.com/hrsh7th/nvim-cmp)** - A completion engine plugin for neovim.
- **[LuaSnip](https://github.com/L3MON4D3/LuaSnip)** - Snippet Engine for Neovim.
- **[SchemaStore.nvim](https://github.com/b0o/SchemaStore.nvim)** - JSON/YAML schemas for Neovim.
- **[rustaceanvim](https://github.com/mrcjkb/rustaceanvim)** - Enhanced Rust support.
- **[roslyn.nvim](https://github.com/seblj/roslyn.nvim)** - Modern C# LSP support.
- **[omnisharp-extended-lsp.nvim](https://github.com/Hoffs/omnisharp-extended-lsp.nvim)** - Extended support for OmniSharp.

### 🌳 Treesitter
- **[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)** - Nvim Treesitter configurations and abstraction layer.
- **[nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects)** - Syntax-aware text objects.
- **[nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag)** - Use treesitter to autoclose and autorename html tags.

### 🛠️ Tooling & Utilities
- **[vim-fugitive](https://github.com/tpope/vim-fugitive)** - A Git wrapper so awesome, it should be illegal.
- **[gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)** - Git integration for buffers (signs, hunks, etc.).
- **[trouble.nvim](https://github.com/folke/trouble.nvim)** - A pretty list for showing diagnostics, references, telescope results, quickfix and location lists.
- **[nvim-dap](https://github.com/mfussenegger/nvim-dap)** - Debug Adapter Protocol client implementation.
- **[nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui)** - A UI for nvim-dap.
- **[neotest](https://github.com/nvim-neotest/neotest)** - A framework for interacting with tests.
- **[vim-dadbod](https://github.com/tpope/vim-dadbod)** - Modern database interface.
- **[tailwindcss-colorizer-cmp.nvim](https://github.com/roobert/tailwindcss-colorizer-cmp.nvim)** - Tailwind CSS color previews in completion.

---

## ⌨️ Keymaps

### General
| Key | Action |
| --- | --- |
| `<leader>pv` | Toggle File Explorer (Neotree / Netrw) |
| `<leader>s` | Search and replace word under cursor |
| `<leader>y` | Yank to system clipboard |
| `<leader>Y` | Yank line to system clipboard |
| `<leader>d` | Delete without yanking |
| `<leader>p` | Paste without yanking |
| `<C-d>` | Scroll down (centered) |
| `<C-u>` | Scroll up (centered) |
| `n` / `N` | Search next/prev (centered) |
| `<C-c>` | Map to `<Esc>` |
| `<leader>f` | Format buffer (Conform) |
| `<leader><leader>` | Source current file (`so`) |

### Search (Telescope)
| Key | Action |
| --- | --- |
| `<leader>pf` | Find Files |
| `<C-p>` | Git Files |
| `<leader>ps` | Grep Search |
| `<leader>pws` | Grep current word |
| `<leader>pWs` | Grep current WORD |
| `<leader>vh` | Help Tags |
| `<leader>/` | Fuzzily search in current buffer |

### Harpoon
| Key | Action |
| --- | --- |
| `<leader>a` | Add file to list |
| `<leader>A` | Prepend file to list |
| `<C-e>` | Toggle quick menu |
| `<leader>1-5` | Select file 1-5 |
| `<leader>r1-5` | Replace file 1-5 |
| `<C-S-N>` | Next file |
| `<C-S-P>` | Previous file |

### Git
| Key | Action |
| --- | --- |
| `<leader>gs` | Git Status (Fugitive) |
| `<leader>hs` | Stage Hunk |
| `<leader>hr` | Reset Hunk |
| `<leader>hp` | Preview Hunk |
| `<leader>hb` | Blame Line |
| `<leader>tb` | Toggle Blame Line |
| `]c` / `[c` | Jump to next/prev change |

### LSP & Diagnostics
| Key | Action |
| --- | --- |
| `<leader>tt` | Toggle Trouble |
| `]t` / `[t` | Next/Prev Trouble item |
| `<leader>q` | Open diagnostic Quickfix list |
| `<leader>th` | Toggle Inlay Hints |
| `K` | Hover Documentation / Peek Folded Lines |
| `<leader>zig` | Restart LSP |

### Debugging (DAP)
| Key | Action |
| --- | --- |
| `<F8>` | Continue |
| `<F10>` | Step Over |
| `<F11>` | Step Into |
| `<F12>` | Step Out |
| `<leader>b` | Toggle Breakpoint |
| `<leader>B` | Conditional Breakpoint |
| `<leader>dr` | Toggle REPL UI |
| `<leader>ds` | Toggle Stacks UI |

### Testing (Neotest)
| Key | Action |
| --- | --- |
| `<leader>tr` | Run Nearest Test |
| `<leader>ts` | Run Test Suite |
| `<leader>td` | Debug Nearest Test |
| `<leader>tv` | Toggle Test Summary |
| `<leader>to` | Open Test Output |

### Misc
| Key | Action |
| --- | --- |
| `<leader>u` | Toggle Undotree |
| `<leader>fb` | Open Oil File Browser |
| `zR` | Open all folds (UFO) |
| `zM` | Close all folds (UFO) |
| `<C-s>e` | Snippet: Expand |
| `<C-s>;` / `<C-s>,` | Snippet: Jump Next/Prev |
| `<C-k>` / `<C-j>` | Quickfix: Next/Prev |
| `<leader>k` / `<leader>j` | Location list: Next/Prev |

---

## 📦 Portable Artifacts (GitLab CI)

This project includes a GitLab CI configuration to build self-contained Neovim artifacts for Linux, macOS, and Windows. These artifacts include:
- Neovim binary.
- All plugins (pre-synced via `lazy.nvim`).
- All required LSP servers, debuggers, and formatters (pre-installed via `mason.nvim`).

### Automated Setup
To install the portable version:
1. Download the `nvim-portable-<os>.tar.gz` artifact for your platform from GitLab CI.
2. Place `setup.sh` in the same directory as the artifact.
3. Run the setup script:
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```
The script will:
- Detect your OS.
- Backup your existing Neovim configuration (`~/.config/nvim`, etc.) to `~/.nvim_backups/`.
- Install Neovim and the configuration to `~/.local/nvim-portable/`.
- Symlink the configuration to standard paths so Neovim works out-of-the-box.

### Rollback
If you need to revert to your previous configuration:
```bash
chmod +x rollback.sh
./rollback.sh
```
This will restore the latest backup found in `~/.nvim_backups/`.

### Manual Usage (Optional)
1. Download the artifact for your platform (`nvim-portable-<os>.tar.gz`).
2. Extract the archive.
3. To run Neovim with the bundled config and data:
   ```bash
   # Linux/macOS
   export XDG_CONFIG_HOME=$(pwd)/build/nvim-config
   export XDG_DATA_HOME=$(pwd)/build/nvim-data
   ./build/nvim-bin/bin/nvim
   ```
   *Note: For Windows, use the equivalent PowerShell/CMD commands to set environment variables.*
