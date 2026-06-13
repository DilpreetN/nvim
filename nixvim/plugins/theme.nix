{
  programs.nixvim = {
    colorschemes = {
      nightfox = {
        enable = true;
        settings = {
          flavour = "duskfox";
          transparent = true;
        };
      };
    };
    extraConfigLua = ''
      -- Ensure transparency for other UI elements
      local function set_transparent()
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
        vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
        vim.api.nvim_set_hl(0, "FoldColumn", { bg = "none" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
        vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
        vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "none" })
      end

      set_transparent()

      -- Re-apply when colorscheme changes
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = set_transparent,
      })
    '';
  };
}
