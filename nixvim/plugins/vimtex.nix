{
  programs.nixvim.plugins.vimtex = {
    enable = true;
    # Use settings instead of init
    settings = {
      view_automatic = 1;
      view_enabled = 1;
      view_method = "zathura";
      quickfix_enabled = 0;
    };
  };
}
