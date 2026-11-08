{
  config,
  pkgs,
  pkgs_unstable,
  lib,
  inputs,
  configRoot,
  ...
}: {
  imports = [
    ./niri.nix
    ./noctalia.nix
    ./cursor.nix
  ];

  home = {
    username = "gamer";
    homeDirectory = "/home/gamer";

    # packages I want to install via hm
    packages = with pkgs; [
      unzip
      mpv
      wl-clipboard-rs
      pkgs_unstable.xwayland-satellite
      (olympus.override { celesteWrapper = "steam-run"; })
      azahar
      nautilus
    ];

    # DO NOT EDIT !!!
    stateVersion = "26.05";
  };

  programs.ghostty.enable = true;

  programs = {
    # Let Home Manager install and manage itself.
    home-manager.enable = true;
    firefox.enable = true;
  };

  manual = {
    html.enable = true;
    json.enable = true;
    manpages.enable = true;
  };
}
