{
  config,
  pkgs,
  lib,
  inputs,
  ...
}: {
  programs.niri = {
    settings = {
      prefer-no-csd = true;

      spawn-at-startup = [
        # { argv = [ "noctalia" ]; }
        { argv = [ "steam" "-bigpicture" ]; }
      ];

      input = {
        warp-mouse-to-focus.enable = true;

        touchpad = {
          enable = true;
          accel-profile = "adaptive";
          accel-speed = 0.2;
          scroll-method = "two-finger";
          click-method = "clickfinger";
          drag = true;
          tap = false;
          disabled-on-external-mouse = true;
        };
      };

      cursor = {
        size = 24;
        hide-after-inactive-ms = 1000;
      };

      outputs."HDMI-A-1" = {
        enable = true;
        mode = {
          width = 1920;
          height = 1080;
          refresh = 59.96;
        };
        # scale = 1.0;
        position = { x = 0; y = 0; };
      };

      layout = {
        gaps = 8.0;

        center-focused-column = "never";

        preset-column-widths = [
          { proportion = 1. / 3.; }
          { proportion = 1. / 2.; }
          { proportion = 2. / 3.; }
        ];

        default-column-width.proportion =  1. / 2.;

        focus-ring = {
          enable = true;
          width = 2;

          active.gradient = {
            relative-to = "workspace-view";
            from = "#6fd6f0";
            to = "#6adad8";
            angle = 30;
          };

          inactive.color = "#505050";
        };

        shadow = {
          offset = { x = 0; y = 5; };
          color = "#0007";
          softness = 30;
          spread = 5;
        };
      };

      window-rules = [
        {
          # baba-is-float = true;
          geometry-corner-radius = {
            bottom-left = 8.;
            bottom-right = 8.;
            top-left = 8.;
            top-right = 8.;
          };
          clip-to-geometry = true;
        }
        {
          matches = [
            {
              app-id = "^quickshell-overview$"; 
              title = "%Picture-in-Picture$";
            }
          ];

          open-floating = true;
        }
        {
          matches = [
            {
              app-id = "steam";
              title = "^notificationtoasts";
            }
          ];

          open-focused = false;

          baba-is-float = true;
          default-floating-position = {
            x = 0;
            y = 0;
            relative-to = "bottom-right";
          };

          block-out-from = "screencast";

          border = {
            enable = true;
            width = 2;
            active.gradient = {
              relative-to = "workspace-view";
              from = "#6fd6f0";
              to = "#6adad8";
              angle = 30;
            };
            inactive.gradient = {
              relative-to = "workspace-view";
              from = "#6fd6f0";
              to = "#6adad8";
              angle = 30;
            };
          };
        }
        {
          matches = [
            {
              app-id = "steam";
              title = "^Steam Big Picture Mode";
            }
          ];

          open-focused = true;
          open-fullscreen = true;
        }
      ];

      layer-rules = [
        { 
          matches = [ { namespace = "^quickshell-overview$"; } ];
          place-within-backdrop = true;
        }
      ];

      # debug.honor-xdg-activation-with-invalid-serial = true; # CHECK

      hotkey-overlay.skip-at-startup = true;

      binds = {
        # "Mod+Space" = {
        #   hotkey-overlay.title = "Open Launcher";
        #   action.spawn = [ "noctalia" "msg" "panel-toggle" "launcher" ];
        # };
        # "Mod+Comma" = {
        #   hotkey-overlay.title = "Open Settings";
        #   action.spawn = [ "noctalia" "msg" "settings-toggle" ];
        # };
        # "Mod+Delete" = {
        #   hotkey-overlay.title = "Open Session";
        #   action.spawn = [ "noctalia" "msg" "panel-toggle" "session" ];
        # };
        "Mod+T" = {
          hotkey-overlay.title = "Open Terminal";
          action.spawn = "ghostty";
        };
        "Mod+O" = {
          hotkey-overlay.title = "Toggle Overview"; 
          repeat = false;
          action.toggle-overview = [];
        };
        "Mod+E" = {
          hotkey-overlay.title = "Open Nautilus";
          action.spawn = "bash -c nautilus";
        };
        "Mod+S" = {
          hotkey-overlay.title = "Open Steam";
          action.spawn = "steam -bigpicture";
        };
        "Mod+Q" = {
          hotkey-overlay.title = "Close Window"; 
          repeat = false;
          action.close-window = [];
        };

        "Mod+Shift+Slash".action.show-hotkey-overlay = [];
        
        "Mod+Left".action.focus-column-left = [];
        "Mod+Down".action.focus-window-down = [];
        "Mod+Up".action.focus-window-up = [];
        "Mod+Right".action.focus-column-right = [];
        "Mod+H".action.focus-column-left = [];
        "Mod+J".action.focus-window-down = [];
        "Mod+K".action.focus-window-up = [];
        "Mod+L".action.focus-column-right = [];

        "Mod+Ctrl+Left".action.move-column-left = [];
        "Mod+Ctrl+Down".action.move-window-down = [];
        "Mod+Ctrl+Up".action.move-window-up = [];
        "Mod+Ctrl+Right".action.move-column-right = [];
        "Mod+Ctrl+H".action.move-column-left = [];
        "Mod+Ctrl+J".action.move-window-down = [];
        "Mod+Ctrl+K".action.move-window-up = [];
        "Mod+Ctrl+L".action.move-column-right = [];

        "Mod+Home".action.focus-column-first = [];
        "Mod+End".action.focus-column-last = [];
        "Mod+Ctrl+Home".action.move-column-to-first = [];
        "Mod+Ctrl+End".action.move-column-to-last = [];

        # Mod+Alt+Ctrl+Left  { move-column-to-monitor-left; }
        # Mod+Alt+Ctrl+Down  { move-column-to-monitor-down; }
        # Mod+Alt+Ctrl+Up    { move-column-to-monitor-up; }
        # Mod+Alt+Ctrl+Right { move-column-to-monitor-right; }
        # Mod+Alt+Ctrl+H     { move-column-to-monitor-left; }
        # Mod+Alt+Ctrl+J     { move-column-to-monitor-down; }
        # Mod+Alt+Ctrl+K     { move-column-to-monitor-up; }
        # Mod+Alt+Ctrl+L     { move-column-to-monitor-right; }
        
        "Mod+Page_Up".action.focus-workspace-up = [];
        "Mod+Page_Down".action.focus-workspace-down = [];
        "Mod+U".action.focus-workspace-up = [];
        "Mod+I".action.focus-workspace-down = [];

        "Mod+Ctrl+Page_Up".action.move-column-to-workspace-up = [];
        "Mod+Ctrl+Page_Down".action.move-column-to-workspace-down = [];
        "Mod+Ctrl+U".action.move-column-to-workspace-up = [];
        "Mod+Ctrl+I".action.move-column-to-workspace-down = [];

        # Mod+Shift+Page_Down { move-workspace-down; }
        # Mod+Shift+Page_Up   { move-workspace-up; }
        # Mod+Shift+U         { move-workspace-down; }
        # Mod+Shift+I         { move-workspace-up; }
        
        "Mod+1".action.focus-workspace = 1;
        "Mod+2".action.focus-workspace = 2;
        "Mod+3".action.focus-workspace = 3;
        "Mod+4".action.focus-workspace = 4;
        "Mod+5".action.focus-workspace = 5;
        "Mod+6".action.focus-workspace = 6;
        "Mod+7".action.focus-workspace = 7;
        "Mod+8".action.focus-workspace = 8;
        "Mod+9".action.focus-workspace = 9;

        "Mod+Ctrl+1".action.move-column-to-workspace = 1;
        "Mod+Ctrl+2".action.move-column-to-workspace = 2;
        "Mod+Ctrl+3".action.move-column-to-workspace = 3;
        "Mod+Ctrl+4".action.move-column-to-workspace = 4;
        "Mod+Ctrl+5".action.move-column-to-workspace = 5;
        "Mod+Ctrl+6".action.move-column-to-workspace = 6;
        "Mod+Ctrl+7".action.move-column-to-workspace = 7;
        "Mod+Ctrl+8".action.move-column-to-workspace = 8;
        "Mod+Ctrl+9".action.move-column-to-workspace = 9;

        "Mod+BracketLeft".action.consume-or-expel-window-left = [];
        "Mod+BracketRight".action.consume-or-expel-window-right = [];

        "Mod+R".action.switch-preset-column-width = [];
        "Mod+Shift+R".action.switch-preset-window-height = [];
        "Mod+Ctrl+R".action.reset-window-height = [];

        "Mod+F".action.maximize-column = [];
        "Mod+Shift+F".action.fullscreen-window = [];
        "Mod+Ctrl+F".action.expand-column-to-available-width = [];

        "Mod+Ctrl+C".action.center-visible-columns = [];

        "Mod+Minus".action.set-column-width = "-10%";
        "Mod+Plus".action.set-column-width = "+10%";
        "Mod+Ctrl+Minus".action.set-window-height = "-10%";
        "Mod+Ctrl+Plus".action.set-window-height = "+10%";

        "Mod+V".action.toggle-window-floating = [];
        "Mod+Shift+V".action.switch-focus-between-floating-and-tiling = [];

        # "Mod+W".toggle-column-tabbed-display = [];

        "Print".action.screenshot = [];
        "Ctrl+Print".action.screenshot-screen = [];
        "Alt+Print".action.screenshot-window = [];

        "Mod+Escape" = {
          allow-inhibiting = false;
          action.toggle-keyboard-shortcuts-inhibit = [];
        };

        "XF86AudioRaiseVolume".action.spawn = [ "noctalia" "msg" "volume-up" ];
        "XF86AudioLowerVolume".action.spawn = [ "noctalia" "msg" "volume-down" ];
        "XF86AudioMute".action.spawn = [ "noctalia" "msg" "volume-mute" ];
        "XF86AudioPlay".action.spawn = [ "noctalia" "media" "toggle" ];
        "XF86AudioNext".action.spawn = [ "noctalia" "media" "next" ];
        "XF86AudioPrev".action.spawn = [ "noctalia" "media" "previous" ];
        "XF86MonBrightnessUp".action.spawn = [ "noctalia" "msg" "brightness-up" ];
        "XF86MonBrightnessDown".action.spawn = [ "noctalia" "msg" "brightness-down" ];

        "Mod+Shift+E".action.quit = [];
        "Ctrl+Alt+Delete".action.quit = [];
      };
    };
  };
}
