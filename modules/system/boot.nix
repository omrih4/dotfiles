{ inputs, ... }: {
  flake.nixosModules.boot = { ... }: {
    imports = [
      inputs.lanzaboote.nixosModules.lanzaboote
      inputs.nixos-eac.nixosModules.default
    ];

    boot = {
      plymouth = {
        enable = true;
      };
      consoleLogLevel = 3;
      kernelParams = [
        "quiet"
        "udev.log_level=3"
        "systemd.show_status=auto"
      ];
      loader = {
        efi.canTouchEfiVariables = true;
      };
      lanzaboote = {
        enable = true;
        pkiBundle = "/var/lib/sbctl";
        autoGenerateKeys.enable = true;
        autoEnrollKeys.enable = true;
      };
    };
    eac = {
      enable = true;
      autoEnrollKeys.enable = true;
    };
  };
}
