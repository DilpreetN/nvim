{
  programs.nixvim.plugins.telescope = {
    enable = true;
    extensions = {
      fzf-native.enable = true;
      ui-select.enable = true;
    };
    settings = {
      extensions = {
        ui-select = {
          __raw = "require('telescope.themes').get_dropdown()";
        };
      };
    };
    keymaps = {
      "<leader>vh" = "help_tags";

      "<leader>sk" = "keymaps";
      "<leader>pf" = "find_files";
      "<leader>pgf" = "git_files";
      "<leader>pws" = "grep_string";
      "<leader>ps" = "live_grep";

      "<leader>fo" = "oldfiles";
      "<leader>gc" = "git_commits";
      "<leader>gb" = "git_branches";

      "<leader>sd" = "diagnostics";
      "<leader>sr" = "resume";
    };
  };
}
