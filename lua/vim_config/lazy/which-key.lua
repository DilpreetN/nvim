return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300
  end,
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)
    wk.add({
      { "<leader>p", group = "[P]roject" },
      { "<leader>p_", hidden = true },
      { "<leader>t", group = "[T]est / [T]rouble" },
      { "<leader>t_", hidden = true },
      { "<leader>v", group = "[V]im / [H]elp" },
      { "<leader>v_", hidden = true },
      { "<leader>s", group = "[S]earch / [R]eplace" },
      { "<leader>s_", hidden = true },
      { "<leader>y", group = "[Y]ank to clipboard" },
      { "<leader>y_", hidden = true },
      { "<leader>d", group = "[D]elete to void" },
      { "<leader>d_", hidden = true },
    })
  end,
}
