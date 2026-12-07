{ self, ... }: {
  flake.homeModules.vim = { ... }: {
    imports = [
      self.homeModules.vim-core
      self.homeModules.vim-theme
      self.homeModules.vim-lsp
      self.homeModules.vim-formatting
      self.homeModules.vim-autocomplete
      self.homeModules.vim-languages
      self.homeModules.vim-plugins
    ];
    programs.nvf.enable = true;
  };
}
