{
  programs.nixvim.plugins.mini = {
    enable = true;
    modules = {
      ai = { n_lines = 500; };
      surround = { };
      statusline = { use_icons = false; };
      icons = { };
    };
    mockDevIcons = true;
  };

  # Explicitly add mini.nvim to be sure it's available
  # though nixvim should handle this.
}
