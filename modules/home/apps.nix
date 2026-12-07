{ inputs, ... }: {
  flake.homeModules.apps = { pkgs, ... }: {
    home.packages = with pkgs; [
      inputs.helium.packages.x86_64-linux.helium

      gh
      mongodb-compass
      jetbrains.idea

      (discord.override {
        withOpenASAR = true;
        withVencord = true;
      })

      zoom-us
      moonlight-qt

      qbittorrent

      fluxer-bin

      kdePackages.kdenlive

      tidal-hifi

      bitwarden-desktop
    ];
  };
}
