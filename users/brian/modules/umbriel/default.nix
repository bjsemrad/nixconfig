{
  inputs,
  osConfig,
  lib,
  ...
}:
let
  outputs =
    {
      thor = {
        "eDP-1" = {
          scale = 1.5;
          vrr = "fullscreen";
        };
      };
      odin = {
        "DP-3" = {
          mode = "3840x2560@60";
          scale = 1.6;
        };
        "DP-2" = {
          mode = "3840x2560@60";
          scale = 1.6;
        };
      };
    }
    .${osConfig.networking.hostName} or { };

  outputsWithWorkspaces = lib.mapAttrs (_: o: o // { workspaces = 10; }) outputs;

  spawn = cmd: "spawn ${cmd}";
  noRepeat = action: {
    inherit action;
    repeat = false;
  };
  whenLocked = action: {
    inherit action;
    allow_when_locked = true;
  };

  workspaceBinds = lib.listToAttrs (
    lib.concatMap (
      i:
      let
        key = toString (lib.mod i 10);
      in
      [
        (lib.nameValuePair "Mod+${key}" "workspace-switch --index ${toString i}")
        (lib.nameValuePair "Mod+Shift+${key}" "window-move-to-workspace --index ${toString i}")
      ]
    ) (lib.range 1 10)
  );

  workspaceRules = [
    [
      1
      "^firefox$"
    ]
    [
      2
      "^discord$"
    ]
    [
      2
      "^org[.]signal[.]Signal$"
    ]
    [
      3
      "^Proton Mail$"
    ]
    [
      3
      "^webapp-gmail$"
    ]
    [
      3
      "^webapp-protonmail$"
    ]
    [
      4
      "^Alacritty$"
    ]
    [
      4
      "^kitty$"
    ]
    [
      4
      "^com[.]mitchellh[.]ghostty$"
    ]
    [
      5
      "^jetbrains-idea$"
    ]
    [
      5
      "^Code$"
    ]
    [
      5
      "^code-url-handler$"
    ]
    [
      6
      "^steam$"
    ]
    [
      7
      "^webapp-todo$"
    ]
    [
      8
      "^webapp-applemusic$"
    ]
    [
      9
      "^Cider$"
    ]
    [
      9
      "^webapp-chatgpt$"
    ]
    [
      9
      "^webapp-claude-ai$"
    ]
    [
      10
      "^BambuStudio$"
    ]
  ];

  floatApps = [
    "^blueman-manager$"
    "^nm-connection-editor$"
    "^pavucontrol$"
    ".*nngceckbapebfimnlniiiahkandclblb.*"
  ];
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    package = null;

    settings = {
      general = {
        xwayland_native_resolution = true;
      };

      environment = {
        GDK_BACKEND = "wayland";
        GTK_THEME = "Adwaita:dark";
        XCURSOR_SIZE = "24";
        QT_QPA_PLATFORM = "wayland";
        NIXOS_OZONE_WL = "1";
        GDK_DPI_SCALE = "1.0";
      };

      output = outputsWithWorkspaces;

      input = {
        keyboard = {
          layout = "us";
          options = "ctrl:nocaps";
          numlock_toggle = true;
        };
        focus.follows_mouse = "sloppy";
        touchpad = {
          natural_scroll = true;
          gestures = {
            three_finger = {
              left = "workspaces";
              right = "workspaces";
              up = "none";
              down = "none";
            };
            four_finger = {
              left = "workspaces";
              right = "workspaces";
              up = "overview";
              down = "overview_spread";
            };
          };
        };
      };

      layout = {
        mode = "scrolling";
        gap = 6;
        extent_presets = [
          0.33
          0.5
          0.66
          0.99
        ];
        scrolling.default_extent_fraction = 0.99;
      };

      appearance = {
        border_width = 2;
        corner_radius = 10;
        blur.radius = 3;
      };

      colors = {
        backdrop = "#121212FF";
        border = {
          focused = "#7FB4CAFF";
          unfocused = "#282C34FF";
        };
      };

      animation.enabled = false;

      hot_corners.top_left = {
        enabled = true;
        delay_ms = 500;
        action = "overview-open";
      };

      keybinds = {
        "Mod+Ctrl+Alt+Shift+S" = "workspace-set-layout scrolling";
        "Mod+Ctrl+Alt+Shift+T" = "workspace-set-layout dwindle";
        "Mod+O" = noRepeat "overview-toggle";

        "Mod+Return" = noRepeat (spawn "ghostty");
        "Mod+Q" = noRepeat "window-close";
        "Mod+E" = noRepeat (spawn "thunar");
        "Mod+B" = noRepeat (spawn "firefox");
        "Mod+G" = noRepeat "window-toggle-floating";
        "Mod+D" = noRepeat (spawn "epochctl launcher provider apps");
        "Mod+Space" = noRepeat (spawn "epochctl launcher providers");
        "Mod+Shift+slash" = noRepeat (spawn "epochctl launcher provider keybinds");
        "Mod+Shift+W" = noRepeat (spawn "epochctl launcher provider windows");
        "Mod+Shift+C" = noRepeat (spawn "epochctl launcher provider clipboard");
        "Mod+Shift+F" = noRepeat (spawn "epochctl launcher provider files");

        "Mod+Alt+Shift+T" = noRepeat (spawn "epochctl panel toggle tailscale");
        "Mod+Alt+Shift+L" = noRepeat (spawn "epochctl panel toggle localsend");
        "Mod+Alt+Shift+W" = noRepeat (spawn "epochctl panel toggle wifi");
        "Mod+Alt+Shift+B" = noRepeat (spawn "epochctl panel toggle bluetooth");
        "Mod+Alt+Shift+A" = noRepeat (spawn "epochctl panel toggle audio");
        "Mod+Alt+Shift+H" = noRepeat (spawn "epochctl panel toggle homeassistant");
        "Mod+Ctrl+Alt+Shift+N" = noRepeat (spawn "epochctl panel toggle notifications");

        "XF86PowerOff" = noRepeat (spawn "$HOME/.config/wlogout/scripts/wlogout.sh");
        "Mod+Ctrl+Shift+P" = noRepeat (spawn "$HOME/.config/wlogout/scripts/wlogout.sh");
        "Mod+Ctrl+Shift+I" = noRepeat (spawn "epochctl capture screenshot region");
        "Mod+Ctrl+Shift+Alt+I" = noRepeat (spawn "epochctl capture screenshot region --annotate");
        "Mod+Ctrl+Alt+Shift+L" = noRepeat (
          spawn ''curl -X GET "https://home.semrad.net/api/webhook/-WaJcaS6CZ1F-V-0exl8Nuhmq"''
        );
        "Mod+Shift+Escape" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };

        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Up" = "window-focus-up";
        "Mod+Down" = "window-focus-down";

        "Mod+Shift+Left" = "window-swap-left";
        "Mod+Shift+Right" = "window-swap-right";
        "Mod+Shift+Up" = "window-swap-up";
        "Mod+Shift+Down" = "window-swap-down";

        "Mod+Shift+Ctrl+Left" = "column-move-left";
        "Mod+Shift+Ctrl+Right" = "column-move-right";

        "Mod+Tab" = "window-focus-last";
        "Mod+F" = noRepeat "window-toggle-fullscreen";
        "Mod+R" = "window-cycle-primary-extent";

        "Mod+Comma" = "window-consume-left";
        "Mod+Period" = "window-consume-or-expel-right";
        "Alt+Period" = "window-consume-or-expel-right";
        "Mod+W" = noRepeat "column-toggle-tabbed";
        "Mod+Alt+Left" = "window-consume-left";
        "Mod+Alt+Right" = "window-consume-right";
        "Mod+Alt+Up" = "column-focus-tab-previous";
        "Mod+Alt+Down" = "column-focus-tab-next";
        "Mod+Alt+O" = "window-consume-or-expel-right";

        "Mod+WheelDown" = "window-focus-left";
        "Mod+WheelUp" = "window-focus-right";
        "Mod+Shift+WheelDown" = {
          action = "workspace-next";
          cooldown_ms = 150;
        };
        "Mod+Shift+WheelUp" = {
          action = "workspace-previous";
          cooldown_ms = 150;
        };

        "Mod+Alt+Ctrl+Right" = "workspace-next";
        "Mod+Alt+Ctrl+Left" = "workspace-previous";
        "Mod+Alt+Ctrl+Shift+Right" = "window-move-to-workspace-next";
        "Mod+Alt+Ctrl+Shift+Left" = "window-move-to-workspace-previous";

        "Mod+Shift+Ctrl+M" = noRepeat (spawn "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle");
        "Mod+Shift+Ctrl+S" = noRepeat (spawn "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle");
        "XF86AudioMute" = whenLocked (spawn "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle");
        "XF86AudioRaiseVolume" = whenLocked (spawn "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+");
        "XF86AudioLowerVolume" = whenLocked (spawn "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-");
        "XF86MonBrightnessUp" = whenLocked (spawn "brightnessctl s 5%+");
        "XF86MonBrightnessDown" = whenLocked (spawn "brightnessctl s 5%-");
      }
      // workspaceBinds;

      window_rule = [
        { blur = true; }
      ]
      ++ map (r: {
        match.app_id = builtins.elemAt r 1;
        default_workspace = builtins.elemAt r 0;
      }) workspaceRules
      ++ map (app: {
        match.app_id = app;
        default_floating = true;
      }) floatApps
      ++ [
        {
          match.app_id = "^Bitwarden$";
          block_capture = true;
        }
        {
          match.title = "^(Picture-in-Picture|Picture in picture)$";
          default_floating = true;
          default_position = {
            x = 20;
            y = 20;
            anchor = "bottom_right";
          };
        }
      ];

      layer_rule = [
        {
          match.namespace = "^(quickshell|epochshell-.*)$";
          blur = true;
          blur_popups = true;
          blur_ignore_alpha = 0.3;
        }
        {
          match.namespace = "^Bitwarden$";
          block_capture = true;
        }
      ];
    };
  };
}
