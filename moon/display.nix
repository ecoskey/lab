{ config, pkgs, pkgs_unstable, lib, inputs, ... }:

{
  imports = [
    inputs.niri.nixosModules.niri
    inputs.noctalia.nixosModules.default
  ];

  programs = {
    niri = {
      enable = true;
      package = pkgs.niri-unstable;
    };

    noctalia = {
      enable = false;
      recommendedServices.enable = true;
    };
  };
}
