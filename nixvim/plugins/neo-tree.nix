{
  programs.nixvim.plugins.neo-tree = {
    enable = true;
    settings = {
      enable_diagnostics = true;
      enable_git_status = true;
      enable_modified_markers = true;
      enable_refresh_on_write = true;
      close_if_last_window = true;
    };
  };
}
