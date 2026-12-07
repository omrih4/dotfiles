{ ... }: {
  flake.nixosModules.network = { pkgs, ... }: {
    networking.networkmanager = {
      enable = true;
      dns = "none";
    };
    networking.nameservers = [
      "9.9.9.9"
      "149.112.112.112"
      "2620:fe::fe"
      "2620:fe::9"
    ];

    systemd.services.NetworkManager-wait-online.enable = false;

    environment.systemPackages = with pkgs; [
      networkmanagerapplet
    ];
  };
}
