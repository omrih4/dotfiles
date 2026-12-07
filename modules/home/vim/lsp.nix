{ ... }: {
  flake.homeModules.vim-lsp = { ... }: {
    programs.nvf.settings.vim = {
      lsp = {
        enable = true;
      };
    };
  };
}
