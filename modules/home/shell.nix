{ ... }: {
  flake.homeModules.shell =
    {
      pkgs,
      ...
    }:
    {
      programs.bash = {
        enable = true;
        shellAliases = {
          "jarvis," = "sudo";

          btw = "echo i use nix btw";

          ls = "${pkgs.eza}/bin/eza";
          l = "${pkgs.eza}/bin/eza -lah";
          ll = "${pkgs.eza}/bin/eza -l";
          la = "${pkgs.eza}/bin/eza -a";
          lt = "${pkgs.eza}/bin/eza --tree";
          lla = "${pkgs.eza}/bin/eza -la";
        };
      };
      programs.kitty = {
        enable = true;
        font.name = "FiraCode Nerd Font";
        settings = {
          background_opacity = 0.5;
          dynamic_background_opacity = "yes";
        };
      };

      programs.direnv.enable = true;
      programs.starship.enable = true;

      programs.btop.enable = true;
      catppuccin = {
        kitty.enable = true;
        btop.enable = true;
      };

      home.packages = with pkgs; [
        eza
      ];
    };
}
