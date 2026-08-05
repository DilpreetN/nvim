# Neovim Configuration

A customized Neovim configuration optimized for Rust, React, .NET, Angular, SQL, and more. This setup uses `lazy.nvim` for plugin management and supports both a standard Lua-based config and a NixVim-based setup.

## Setup (Direct git pull)

```sh
git submodule update --init --recursive
chmod +x stow.sh && ./stow.sh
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

## 📦 Portable Artifact (Windows Airgapped)

GitHub Actions builds a self-contained Windows artifact containing pre-installed plugins (lazy.nvim), LSP servers, DAP adapters, and treesitter parsers — no internet required on the target machine.

**Prerequisites on the target:** Neovim and Node.js must already be installed.

**Artifact contents:**
- `nvim/` — config (lua, init.lua, vendor/lazy.nvim, lazy-lock.json)
- `nvim-data/` — pre-installed lazy plugins, Mason tools, treesitter parsers (Windows-native binaries)
- `setup.sh` / `rollback.sh`

### Install

1. Download `nvim-portable-windows.zip` from the [latest GitHub Release](../../releases/latest).
2. Extract the zip.
3. Run in **git-bash**:
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

The script backs up any existing `%LOCALAPPDATA%\nvim` and `%LOCALAPPDATA%\nvim-data`, then copies the bundled config and data into place.

### Rollback

```bash
chmod +x rollback.sh
./rollback.sh
```

Restores the most recent backup from `~/.nvim_backups/`.

### Troubleshooting

**`E5113: Lua chunk: ... module 'vim.uri' not found`, or a wall of `E480`/`E488`/`E492` errors from `C:\Program Files\Vim\vim92\...`**

Caused by a coexisting Vim install leaving `VIM` / `VIMRUNTIME` pointed at itself. Neovim honors `$VIMRUNTIME` (falling back to `$VIM`) when locating its own runtime, so it sources Vim 9.2's Vim9script runtime files (which it can't parse) and never finds its own Lua stdlib.

`setup.sh` removes user-scope `VIM`/`VIMRUNTIME`, installs a `vim` → `nvim` shim on PATH (works in cmd, PowerShell, and git-bash), and adds a `vim=nvim` alias to both git-bash (`~/.bashrc`) and the PowerShell profile (`$PROFILE`) as a fallback in case Vim still precedes the shim on PATH. If it prints a machine-scope warning, finish the fix in an **elevated** PowerShell:

```powershell
[Environment]::SetEnvironmentVariable('VIM',$null,'Machine')
[Environment]::SetEnvironmentVariable('VIMRUNTIME',$null,'Machine')
```

Open a new shell afterward — running shells keep the stale values.

### Building a new release

Push a `v*` tag:
```bash
git tag v1.0.0
git push origin v1.0.0
```

The GitHub Actions workflow runs on `windows-latest`, compiles Windows-native binaries, and publishes a Release with the zip attached.
