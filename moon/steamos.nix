{ config, pkgs, pkgs_unstable, inputs, ... }:
{
  imports = [
    # inputs.nixos-hardware.nixosModules.common-gpu-nvidia
  ];

  hardware = {
    graphics.enable = true;
    nvidia.open = true;
    # nvidia.prime = {
    #   offload.enable = true;
    #   nvidiaBusId = "PCI:8@0:0:0";
    # };
    xone.enable = true;
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  # User for steamos autologin. Not a member of @wheel
  users.users."gamer" = {
    isNormalUser = true;
  };

  networking.networkmanager.enable = true;

  services = {
    # Enable sound with pipewire.
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    getty.autologinUser = "gamer";
    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "niri-session";
          user = "gamer";
        };
      };
    };
  };


  programs = {
    gamemode = {
      enable = true;
      settings = {
        general = {
          renice = 10;
        };
      };
    };

    steam = {
      enable = true;
      extest.enable = true;
    };
  };
}
