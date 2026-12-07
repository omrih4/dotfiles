{ ... }: {
  flake.homeModules.vim-plugins-binds = { ... }: {
    programs.nvf.settings.vim = {
      binds = {
        whichKey.enable = true;
        cheatsheet.enable = true;
        hardtime-nvim.enable = true;
      };
    };
  };
}
