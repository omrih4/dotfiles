{ ... }: {
  flake.homeModules.vim-theme = { ... }: {
    programs.nvf.settings.vim = {
      theme = {
        enable = true;
        name = "catppuccin";
        style = "mocha";
      };
    };
  };
}
