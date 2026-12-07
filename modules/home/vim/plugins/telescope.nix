{ ... }: {
  flake.homeModules.vim-plugins-telescope = { pkgs, ... }: {
    programs.nvf.settings.vim = {
      startPlugins = with pkgs.vimPlugins; [
        telescope-ui-select-nvim
      ];

      telescope = {
        enable = true;
        setupOpts = {
          extensions = {
            "ui-select" = { };
          };
        };
      };

      luaConfigRC.telescope-ui-select = ''
        require("telescope").load_extension("ui-select")
      '';
    };
  };
}
