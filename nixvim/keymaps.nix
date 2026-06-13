{ ... }:

{
  programs.nixvim = {
    # Keymaps
    keymaps = [
      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>nohlsearch<CR>";
      }
      {
        mode = "n";
        key = "<leader>q";
        action.__raw = "vim.diagnostic.setloclist";
        options.desc = "Open diagnostic [Q]uickfix list";
      }
      {
        mode = "t";
        key = "<Esc><Esc>";
        action = "<C-\\><C-n>";
        options.desc = "Exit terminal mode";
      }
      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w><C-h>";
        options.desc = "Move focus to the left window";
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w><C-l>";
        options.desc = "Move focus to the right window";
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w><C-j>";
        options.desc = "Move focus to the lower window";
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w><C-k>";
        options.desc = "Move focus to the upper window";
      }
    ];

    extraConfigLua = ''
      -- Telescope specialized searches
      vim.keymap.set('n', '<leader>/', function()
        require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
          winblend = 10,
          previewer = false,
        })
      end, { desc = '[/] Fuzzily search in current buffer' })


      vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
      vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

      vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines (keep cursor)" })

      vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down (centered)" })
      vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up (centered)" })

      vim.keymap.set("n", "n", "nzzzv", { desc = "Search next (centered)" })
      vim.keymap.set("n", "N", "Nzzzv", { desc = "Search previous (centered)" })

      vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "[p]aste without yank" })

      vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "[y]ank to system clipboard" })
      vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "[Y]ank line to clipboard" })

      vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "[d]elete without yank" })

      vim.keymap.set({ "i", "n" }, "<C-c>", "<Esc>", { desc = "Map Ctrl-c to <Esc>" })

      vim.keymap.set("n", "Q", "<nop>", { desc = "Disable Q" })

      vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux new tmux-sessionizer<CR>", { desc = "Open tmux sessionizer" })

      vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz", { desc = "Quickfix: Next" })
      vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz", { desc = "Quickfix: Previous" })

      vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Location list: Next" })
      vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Location list: Previous" })

      vim.keymap.set("n", "<leader>s",
        [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
        { desc = "[s]earch and replace word under cursor" })

      -- UFO specialized keymaps
      vim.keymap.set('n', 'zR', require('ufo').openAllFolds, {desc = "Open all folds"})
      vim.keymap.set('n', 'zM', require('ufo').closeAllFolds, {desc = "Close all folds"})

      vim.keymap.set('n', 'K', function()
        local winid = require('ufo').peekFoldedLinesUnderCursor()
        if not winid then
          vim.lsp.buf.hover()
        end
      end)

      vim.keymap.set('n', '<leader>th', function()
        local is_enabled = vim.lsp.inlay_hint.is_enabled()
        vim.lsp.inlay_hint.enable(not is_enabled)
      end, {desc = "[T]oggle inlay[h]ints"})

      vim.keymap.set('n', '<leader>pv', ':Neotree toggle<CR>',{desc = "[P]roject Neotree [V]iew"})
    '';
  };
}
