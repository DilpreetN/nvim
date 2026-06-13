{ pkgs, ... }:

{
  imports = [
    ./options.nix
    ./keymaps.nix
    ./plugins/cmp.nix
    ./plugins/which-key.nix
    ./plugins/telescope.nix
    ./plugins/lsp.nix
    ./plugins/lsp_signature.nix
    ./plugins/neo-tree.nix
    ./plugins/treesitter.nix
    ./plugins/mini.nix
    ./plugins/ufo.nix
    ./plugins/oil.nix
    ./plugins/harpoon.nix
    ./plugins/theme.nix
    ./plugins/fugitive.nix
    ./plugins/mini.nix
    ./plugins/sleuth.nix
    ./plugins/conform.nix
    ./plugins/gitsigns.nix
    ./plugins/autopairs.nix
    ./plugins/todo-comments.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;

    clipboard.register = "unnamedplus";
    clipboard.providers.wl-copy.enable = true;

    plugin.web-devicons.enable = true;
    extraPackages = with pkgs; [
      lua-language-server
      rust-analyzer
      nodePackages.typescript-language-server
      nodePackages.eslint
      nodePackages.eslint_d
      bash-language-server
      texlab
      nil
      vscode-langservers-extracted

      # Formatters/Linters
      stylua
      nodePackages.prettier

      # Clipboard
      xclip
      wl-clipboard

      # Tools
      ripgrep
      fd
      gcc
    ];

    # Auto-commands
    autoCmd = [
      {
        event = [ "TextYankPost" ];
        desc = "Highlight when yanking (copying) text";
        callback = {
          __raw = "function() vim.highlight.on_yank() end";
        };
      }
    ];

    # Extra Lua Config for complex functions
    extraConfigLua = ''
      -- UFO specialized settings
      vim.o.foldcolumn = '1'
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true

      -- Remove Unused Imports logic for TypeScript
      _G.remove_unused_imports = function()
        local diagnostics = vim.diagnostic.get(0)
        local edits = {}
        for _, diag in ipairs(diagnostics) do
          if diag.message:match 'is declared but its value is never read' then
            local line = diag.lnum
            local line_text = vim.api.nvim_buf_get_lines(0, line, line + 1, false)[1]
            if line_text and line_text:match '^import%s+' then
              if line_text:match '{.*}' then
                local before, imports, after = line_text:match '^(import%s+[%w%s]*)(%b{})(%s+from.*)$'
                if imports then
                  local unused_import = diag.message:match '(%w+)'
                  local updated_imports = imports:gsub('(%s*,?%s*)' .. unused_import .. '(%s*,?)', function(pre, post)
                    if pre:match '^%s*,%s*$' then return ' '
                    elseif post:match '^%s*,%s*$' then return post
                    else return pre .. post end
                  end)
                  if updated_imports:match '^%s*{[%s]*}%s*$' then
                    table.insert(edits, { line = line, new_text = "" })
                  else
                    table.insert(edits, { line = line, new_text = before .. updated_imports .. after })
                  end
                end
              else
                local name = line_text:match '^import%s+(%w+)%s+from.*$'
                if name and name == diag.message:match '(%w+)' then
                  table.insert(edits, { line = line, new_text = "" })
                end
              end
            end
          end
        end
        table.sort(edits, function(a, b) return a.line > b.line end)
        for _, edit in ipairs(edits) do
          if edit.new_text ~= "" then
            vim.api.nvim_buf_set_lines(0, edit.line, edit.line + 1, false, { edit.new_text })
          else
            vim.api.nvim_buf_set_lines(0, edit.line, edit.line + 1, false, {})
          end
        end
      end
    '';
  };
}
