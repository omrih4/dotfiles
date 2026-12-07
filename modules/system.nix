{ ... }: {
  flake.nixosModules.system = { pkgs, ... }: {
    nix.settings = {
      substituters = [
        "https://nvf.cachix.org"
      ];
      trusted-public-keys = [
        "nvf.cachix.org-1:GMQWiUhZ6ux9D5CvFFMwnc2nFrUHTeGaXRlVBXo+naI="
      ];
    };

    services.btrfs.autoScrub.enable = true;

    services.locate.enable = true;

    hardware.bluetooth.enable = true;

    # Enable access to epomaker keyboard
    services.udev.extraRules = ''KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"'';

    services.usbmuxd.enable = true;

    programs.ssh = {
      startAgent = true;
      enableAskPassword = true;
    };

    environment.variables = {
      SSH_ASKPASS_REQUIRE = "prefer";
    };

    virtualisation.libvirtd = {
      enable = true;
      qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
    };

    programs.virt-manager.enable = true;

    virtualisation.docker.enable = true;
    programs.git = {
      enable = true;
      package = pkgs.git.override { withLibsecret = true; };
      lfs.enable = true;
    };

    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

    time.timeZone = "Asia/Jerusalem";

    services.getty.autologinUser = "omrih";

    services.flatpak.enable = true;

    services.tailscale.enable = true;

    services.desktopManager.plasma6.enable = true;
    services.displayManager.plasma-login-manager.enable = true;

    programs.steam = {
      enable = true;
      protontricks.enable = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
        proton-cachyos-bin
      ];
    };
    programs.gamemode.enable = true;

    programs.gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };

    services.libinput.enable = true;
    nixpkgs.config.allowUnfree = true;
    nixpkgs.config.nvidia.acceptLicense = true;

    programs.firefox.enable = true;

    programs.nh = {
      enable = true;
      flake = "/home/omrih/dotfiles";
    };

    environment.systemPackages = with pkgs; [
      wget

      _7zz

      uv
      nodejs
      pnpm

      wineWow64Packages.stable

      # Allow mounting iphone
      libimobiledevice
    ];
    environment.localBinInPath = true;
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        (pkgs.runCommand "steamrun-lib" { } "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
      ];
    };

    programs.appimage.enable = true;
    programs.appimage.binfmt = true;

    programs.java.enable = true;
    programs.java.package = pkgs.javaPackages.compiler.temurin-bin.jdk-25;

    services.mongodb.enable = true;
    services.mongodb.package = pkgs.mongodb-ce;

    fonts.packages = with pkgs; [
      font-awesome
      nerd-fonts.fira-code
    ];

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    system.stateVersion = "26.11"; # Did you read the comment?
  };
}
