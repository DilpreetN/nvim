{
  programs.nixvim = {
    plugins.fugitive.enable = true;

    extraConfigLua = ''
      vim.keymap.set("n", "<leader>gs", vim.cmd.Git, { desc = "Open [g]it [s]tatus window" })
    '';
  };
}
