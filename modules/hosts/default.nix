{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.nixosConfigurations = lib.genAttrs [ "laptop" "pc" ] (
    name:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        self.nixosModules.${name}
        self.nixosModules.disk
        self.nixosModules.system
        self.nixosModules.boot
        self.nixosModules.network
        self.nixosModules.user
        self.nixosModules.home-manager
      ];
    }
  );
}
