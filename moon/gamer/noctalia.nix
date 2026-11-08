{
  config,
  pkgs,
  lib,
  inputs,
  configRoot,
  ...
}: {
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    # enable = true;
    # systemd.enable = true;

    settings = {
      shell = {
        telemetry_enabled = false;
        launcher = {
          app_grid = true;
          compact = true;
        };
        panel = {
          open_near_click_control_center = true;
        };
        screenshot = {
          save_to_file = false;
        };
      };

      idle = {
        behavior_order = [ "lock" "screen-off" "lock-and-suspend" ];
        pre_action_fade_seconds = 30;
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 600.0;
          };
          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = true;
            timeout = 900.0;
          };
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 720.0;
          };
        };
      };

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Tokyo-Night";
      };

      wallpaper = {
        enabled = true;
        transition_on_startup = true;
        directory = "${config.home.homeDirectory}/wallpapers";
      };

      weather = {
        unit = "imperial";
      };

      widget.clock = {
        format = "%a %l:%M %p";
        tooltip_format = "%a  %b %e %Y %l:%M %p";
      };

      bar.default = {
        end = [ "group:g2" "group:g1" "group:g3" ];
        start = [ "group:g5" "group:g4" ];
        thickness = 24;
        capsule_group = [ 
          {
            accordion = false;
            accordion_direction = "end";
            enabled = true;
            fill = "surface_variant";
            id = "g1";
            members = [ "network" "bluetooth" ];
            opacity = 1.0;
            padding = 6.0;
          }
          {
            accordion = false;
            accordion_direction = "end";
            enabled = true;
            fill = "surface_variant";
            id = "g2";
            members = [ "tray" "notifications" "caffeine" ];
            opacity = 1.0;
            padding = 6.0;
          }
          {
            accordion = false;
            accordion_direction = "end";
            enabled = true;
            fill = "surface_variant";
            id = "g3";
            members = [ "control-center" "session" ];
            opacity = 1.0;
            padding = 6.0;
          }
          {
            accordion = false;
            accordion_direction = "end";
            enabled = true;
            fill = "surface_variant";
            id = "g4";
            members = [ "battery" "brightness" "volume" "temp" ];
            opacity = 1.0;
            padding = 6.0;
          }
          {
            accordion = false;
            accordion_direction = "end";
            enabled = true;
            fill = "surface_variant";
            id = "g5";
            members = [ "launcher" "workspaces" ];
            opacity = 1.0;
            padding = 6.0;
          }
        ];
      };
    };
  };
}
