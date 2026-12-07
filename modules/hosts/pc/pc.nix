{ self, ... }: {
  flake.nixosModules.pc = { pkgs, ... }: {
    imports = [
      self.nixosModules.pc-hardware
    ];

    networking.hostName = "pc";

    # label should be set at install w/ sudo e2label /dev/disk/by-id/<disk> media
    fileSystems."/mnt/hdd" = {
      device = "/dev/disk/by-label/media";
      fsType = "ext4";
      options = [
        "nofail"
        "x-systemd.device-timeout=10s"
      ];
    };

    services.sunshine = {
      enable = true;
      package = pkgs.sunshine.override {
        cudaSupport = true;
      };
      autoStart = true;
      capSysAdmin = true; # only needed for Wayland -- omit this when using with Xorg
      openFirewall = true;
    };
    # needed for sunshine input
    hardware.uinput.enable = true;

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia.open = true;
  };
}
