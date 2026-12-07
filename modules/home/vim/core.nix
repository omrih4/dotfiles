{ ... }: {
  flake.homeModules.vim-core = { ... }: {
    programs.nvf.settings.vim = {
      undoFile.enable = true;
      clipboard = {
        enable = true;
        providers.wl-copy.enable = true;
        registers = "unnamedplus";
      };

      utility = {
        sleuth.enable = true;
      };
      autopairs.nvim-autopairs.enable = true;
      git.enable = true;
    };
  };
}
