{ inputs, self, ... }: {
  imports = [ inputs.home-manager.flakeModules.home-manager ];

  flake.nixosModules.home-manager = { ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = { inherit inputs; };
      users.omrih = {
        imports = [
          inputs.nvf.homeModules.default
          inputs.catppuccin.homeModules.catppuccin
          self.homeModules.default
        ];
      };
    };
  };
}
