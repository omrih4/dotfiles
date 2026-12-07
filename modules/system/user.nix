{ ... }: {
  flake.nixosModules.user = { ... }: {
    users.users.omrih = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "input"
        "libvirtd"
        "docker"
        "gamemode"
        "uinput"
      ];
    };
  };
}
