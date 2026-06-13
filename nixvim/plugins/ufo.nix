{
  programs.nixvim.plugins.nvim-ufo = {
    enable = true;
    settings = {
      provider_selector = ''
        function()
          return { 'lsp', 'indent' }
        end
      '';
    };
  };
}
