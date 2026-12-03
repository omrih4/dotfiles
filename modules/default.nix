{
  inputs,
  pkgs,
  ...
}
{
  imports = [
    ./desktop.nix
    ./shell.nix
    ./obs.nix
    ./vim
    ./vscode.nix
    ./games.nix
  ];

  home.packages = with pkgs; [
    inputs.helium-browser.packages.x86_64-linux.helium

    gh
    mongodb-compass
    jetbrains.idea

    vesktop

    zoom-us
    moonlight-qt

    qbittorrent

    fluxer-bin

    kdePackages.kdenlive

    tidal-hifi
  ];
}
