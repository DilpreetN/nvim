{ pkgs, lib, ... }:
{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings = {
      notify_on_error = true;
      notify_no_formatters = true;
      format_on_save = ''
        function(bufnr)
          local disable_filetypes = { c = true, cpp = true }
          local lsp_format_opt
          if disable_filetypes[vim.bo[bufnr].filetype] then
            lsp_format_opt = 'never'
          else
            lsp_format_opt = 'fallback'
          end
          return {
            timeout_ms = 5000,
            lsp_format = lsp_format_opt,
          }
        end
      '';

      formatters_by_ft = {
        javascriptreact = [ "prettier" ];
        typescriptreact = [ "prettier" ];
        lua = [ "stylua" ];
        javascript = {
          __unkeyed-1 = "prettierd";
          __unkeyed-2 = "prettier";
          stop_after_first = true;
        };
        typescript = {
          __unkeyed-1 = "prettierd";
          __unkeyed-2 = "prettier";
          stop_after_first = true;
        };

        formatters = {
          prettierd = {
            command = "${lib.getExe pkgs.prettierd}";
          };
        };
      };
    };
  };
}
