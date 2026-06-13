{
  programs.nixvim.plugins = {
    lazydev.enable = true;
    lsp = {
      enable = true;
      inlayHints = true;
      onAttach = ''
        if client.server_capabilities.documentHighlightProvider then
          local highlight_augroup = vim.api.nvim_create_augroup('nixvim-lsp-highlight', { clear = false })
          vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
            buffer = bufnr,
            group = highlight_augroup,
            callback = vim.lsp.buf.document_highlight,
          })
          vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
            buffer = bufnr,
            group = highlight_augroup,
            callback = vim.lsp.buf.clear_references,
          })
          vim.api.nvim_create_autocmd('LspDetach', {
            group = vim.api.nvim_create_augroup('nixvim-lsp-detach', { clear = true }),
            callback = function(event)
              vim.lsp.buf.clear_references()
              vim.api.nvim_clear_autocmds { group = 'nixvim-lsp-highlight', buffer = event.buf }
            end,
          })
        end
        vim.diagnostic.config({
          virtual_text = true,
        })
        vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(
          vim.lsp.diagnostic.on_publish_diagnostics, {
            update_in_insert = true,  -- shows diagnostics as you type
        })
      '';
      servers = {
        lua_ls = {
          enable = true;
          settings = {
            Lua = {
              completion = {
                callSnippet = "Replace";
              };
              diagnostics = {
                globals = [ "vim" ];
              };
            };
          };
        };
        js_ls.enable = true;
        ts_ls = {
          enable = true;
          filetypes = [
            "javascript"
            "javascriptreact"
            "typescript"
            "typescriptreact"
          ];
        };
        html.enable = true;
        cssls.enable = true;
        eslint = {
          enable = true;
          settings = {
            workingDirectory = {
              mode = "auto";
            };
            experimental = {
              useFlatConfig = true;
            };
            format = {
              enable = true;
            };
          };
        };
        bashls.enable = true;
        nil_ls = {
          enable = true;
          settings = {
            nix.flake.autoEval = true;
          };
        };
        texlab.enable = true;
        gitlab_ci_ls.enable = true;
        dockerls.enable = true;
        docker_compose_language_service.enable = true;
        docker_language_server.enable = true;
        jsonls.enable = true;
        rust_analyzer = {
          enable = true;
          installCargo = false;
          installRustc = false;
        };
        tailwindcss.enable = true;
        terraformls.enable = true;
      };
      keymaps = {
        diagnostic = {
          "[d" = "goto_prev";
          "]d" = "goto_next";
          "<leader>e" = "open_float";
          "<leader>q" = "setloclist";
        };
        lspBuf = {
          "gd" = "definition";
          "gD" = "declaration";
          "gr" = "references";
          "gI" = "implementation";
          "M" = "hover";
          "<leader>D" = "type_definition";
          "<leader>ds" = "document_symbol";
          "<leader>rn" = "rename";
          "<leader>ca" = "code_action";
        };
      };
    };
  };
  programs.nixvim.plugins.fidget.enable = true;
}
