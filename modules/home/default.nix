{ self, ... }: {
  flake.homeModules.default = { ... }: {
    imports = [
      self.homeModules.base
      self.homeModules.apps
      self.homeModules.shell
      self.homeModules.desktop
      self.homeModules.obs
      self.homeModules.games
      self.homeModules.vscode
      self.homeModules.vim
    ];
  };
}
