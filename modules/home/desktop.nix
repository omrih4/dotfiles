{ ... }: {
  flake.homeModules.desktop =
    {
      pkgs,
      ...
    }:
    {
      catppuccin = {
        gtk.icon.enable = true;
        qt5ct.enable = true;
        mpv.enable = true;
      };

      programs.mpv = {
        enable = true;

        package = (
          pkgs.mpv.override {
            mpv-unwrapped = pkgs.mpv-unwrapped.override {
              waylandSupport = true;
            };

            scripts = with pkgs.mpvScripts; [
              uosc
              thumbfast
            ];
          }
        );

        config = {
          hwdec = "nvdec";
          profile = "high-quality";
          video-sync = "display-resample";
        };
      };
      home.packages = with pkgs; [
        wl-clipboard

        fastfetch

        pwvucontrol
      ];
    };
}
