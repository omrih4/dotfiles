{ self, ... }: {
  flake.homeModules.vim-plugins = { ... }: {
    imports = [
      self.homeModules.vim-plugins-binds
      self.homeModules.vim-plugins-telescope
    ];
  };
}
