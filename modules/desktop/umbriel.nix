{ inputs, ... }:
{
  flake.modules.nixos."desktop/umbriel" = { pkgs, inputs, lib, ... }: {
    imports = [
      inputs.umbriel.nixosModules.default
    ];

    programs.umbriel.enable = true;
    programs.dconf.enable = true;

    services.displayManager.ly = {
      enable = true;
      settings = {
	numlock = true;
	animation = "matrix";
      };
    };
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.swaylock = { };

    services.udisks2.enable = true;
    hardware.i2c.enable = true;
    users.users.kim.extraGroups = [ "i2c" ];

    programs.kdeconnect.enable = true;

    my-nixos.packages = {
      inherit (pkgs) qalculate-gtk ncdu ddcutil imv mediainfo foot zathura
      cliphist wl-clipboard libnotify udiskie nwg-look glib
      gsettings-desktop-schemas adw-gtk3 gnome-themes-extra bibata-cursors
      papirus-icon-theme jq;
      inherit (pkgs.kdePackages) qt6ct;
    };

    nix.settings = {
      extra-substituters = [ "https://umbriel.cachix.org" ];
      extra-trusted-public-keys = [
	"umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
      ];
    };
  };

  flake.modules.homeManager."desktop/umbriel" = { ... }: {
    imports = [ inputs.umbriel.homeModules.default ];

    programs.umbriel = {
      enable = true;

      settings = {
        include.optional.files = [ "noctalia.toml" ];

        general = {
          autostart = [
            "noctalia"
            "wl-paste --watch cliphist store"
            "kdeconnect-indicator"
          ];
          mod_key = "Super";
          show_cheatsheet = false;
          focus_on_activate = false;
        };

        environment.QT_QPA_PLATFORMTHEME = "qt6ct";

        output = {
          "eDP-1".enabled = false;

          "HDMI-A-1" = {
            mode = "1920x1080@120";
            position = [ 0 0 ];
            hdr = "off";
            bit_depth = 8;
            vrr = "disabled";
            workspaces = [ "1" "2" "3" "4" "5" ];
          };
        };

        input = {
          keyboard = {
            layout = "br";
            variant = "abnt2";
            repeat_rate = 25;
            repeat_delay = 600;
            numlock_toggle = true;
          };

          focus = {
            follows_mouse = "sloppy";
            hover_raises = false;
          };

          cursor = {
            theme = "Bibata-Modern-Classic";
            size = 24;
            follows_focus = false;
            warp_on_open = false;
          };

          mouse.natural_scroll = false;

          touchpad = {
            tap = true;
            tap_and_drag = true;
            drag_lock = "timeout";
            natural_scroll = true;
            disable_while_typing = true;

            gestures = {
              three_finger = {
                up = "workspaces";
                down = "workspaces";
                left = "workspaces";
                right = "workspaces";
              };
              four_finger = {
                up = "overview";
                down = "overview_spread";
                left = "none";
                right = "none";
              };
            };
          };
        };

        layout = {
          mode = "master";
          gap = 8;
          extent_presets = [ 0.5 0.8 1.0 ];

          master = {
            position = "left";
            default_width_fraction = 0.55;
            new_becomes_master = true;
          };

          scrolling = {
            default_extent_fraction = 0.8;
            center_focused = "never";
          };
        };

        workspaces = { back_and_forth = true; };

        workspace = [
          {
            name = "2";
            layout = { mode = "scrolling"; };
          }
          {
            name = "3";
            layout = { mode = "scrolling"; };
          }
          {
            name = "5";
            persistent = false;
          }
        ];

        appearance = {
          prefer_no_csd = true;
          border_width = 2;
          corner_radius = 10;

          title_bar = { mode = "off"; };
          shadow = { enabled = true; };

          blur = {
            enabled = true;
            optimized = true;
            passes = 2;
            radius = 3;
            noise = 0.02;
            brightness = 0.9;
            contrast = 0.9;
            saturation = 1.1;
          };
        };

        animation = {
          workspaces = { style = "slide"; };
          layers = { enabled = false; };
        };

        hot_corners = {
          top_left = {
            enabled = true;
            delay_ms = 500;
            action = "overview-open";
          };
        };

        keybinds = {
          # Aplicativos e sessão
          "Mod+D" = { action = "spawn noctalia msg panel-toggle launcher"; repeat = false; };
          "Mod+Return" = { action = "spawn foot"; repeat = false; };
          "Mod+S" = { action = "spawn noctalia msg settings-toggle"; repeat = false; };
          "Alt+V" = { action = "spawn noctalia msg panel-toggle clipboard"; repeat = false; };
          "Alt+Period" = { action = "spawn noctalia msg panel-toggle launcher /emo"; repeat = false; };
          "Mod+P" = { action = "spawn noctalia msg panel-toggle session"; repeat = false; };
          "Mod+Shift+E" = { action = "session-quit"; repeat = false; };
          "Mod+Q" = { action = "window-close"; repeat = false; };
          "Mod+Shift+Q" = { action = "window-kill"; repeat = false; };
          "Mod+Shift+Escape" = { action = "shortcuts-inhibit-toggle"; allow_when_inhibited = true; repeat = false; };

          # Foco
          "Mod+H" = "window-focus-left";
          "Mod+J" = "window-focus-down";
          "Mod+K" = "window-focus-up";
          "Mod+L" = "window-focus-right";
          "Mod+Shift+Tab" = { action = "spawn noctalia msg window-switcher hold"; repeat = false; };
          "Mod+Tab" = { action = "column-focus-tab-next"; repeat = false; };

          # Trocar janelas
          "Mod+Shift+Left" = "window-swap-left";
          "Mod+Shift+Down" = "window-swap-down";
          "Mod+Shift+Up" = "window-swap-up";
          "Mod+Shift+Right" = "window-swap-right";
          "Mod+Shift+H" = "window-swap-left";
          "Mod+Shift+J" = "window-swap-down";
          "Mod+Shift+K" = "window-swap-up";
          "Mod+Shift+L" = "window-swap-right";

          # Estado de janela
          "Mod+T" = { action = "window-toggle-floating"; repeat = false; };
          "Mod+Shift+T" = { action = "window-focus-switch-floating"; repeat = false; };
          "Mod+F" = { action = "window-toggle-fullscreen"; repeat = false; };
          "Mod+Shift+F" = { action = "window-toggle-windowed-fullscreen"; repeat = false; };
          "Mod+G" = { action = "window-toggle-pinned"; repeat = false; };
          "Mod+W" = { action = "column-toggle-tabbed"; repeat = false; };
          "Mod+O" = { action = "overview-toggle spread"; repeat = false; };

          # Layout
          "Mod+N" = { action = "workspace-set-layout toggle"; repeat = false; };
          "Mod+Shift+Return" = { action = "layout-toggle-split"; repeat = false; };
          "Mod+A" = "window-set-primary-extent 1.0";
          "Mod+R" = "window-cycle-primary-extent";
          "Mod+Shift+R" = "window-cycle-primary-extent-back";
          "Mod+Comma" = "window-consume-left";
          "Mod+Period" = "window-consume-right";
          "Mod+Ctrl+Comma" = "window-consume-from-left";
          "Mod+Ctrl+Period" = "window-consume-from-right";
          "Mod+Left" = "window-consume-left";
          "Mod+Right" = "window-consume-right";
          "Mod+Up" = "window-move-up";
          "Mod+Down" = "window-move-down";
          "Mod+Alt+Comma" = "workspace-previous";
          "Mod+Alt+Period" = "workspace-next";

          # Monitores
          "Mod+Shift+Comma" = "output-focus-left";
          "Mod+Shift+Period" = "output-focus-right";
          "Mod+Alt+Left" = "window-move-to-output-left";
          "Mod+Alt+Right" = "window-move-to-output-right";
          "Mod+Ctrl+Shift+Comma" = "workspace-move-to-output-left";
          "Mod+Ctrl+Shift+Period" = "workspace-move-to-output-right";

          # Workspaces
          "Mod+1" = "workspace-switch 1";
          "Mod+2" = "workspace-switch 2";
          "Mod+3" = "workspace-switch 3";
          "Mod+4" = "workspace-switch 4";
          "Mod+5" = "workspace-switch 5";
          "Mod+Shift+1" = "window-move-to-workspace 1";
          "Mod+Shift+2" = "window-move-to-workspace 2";
          "Mod+Shift+3" = "window-move-to-workspace 3";
          "Mod+Shift+4" = "window-move-to-workspace 4";
          "Mod+Shift+5" = "window-move-to-workspace 5";

          # Scratchpad
          "Mod+Minus" = "scratchpad-toggle";
          "Mod+I" = { action = "window-toggle-scratchpad"; repeat = false; };
          "Alt+Tab" = { action = "scratchpad-focus-next"; repeat = false; };
          "Mod+Space" = "scratchpad-toggle";
          "Mod+Shift+Space" = { action = "window-move-to-scratchpad"; repeat = false; };
          "Mod+Ctrl+Space" = { action = "window-restore-from-scratchpad"; repeat = false; };

          # Scroll
          "Mod+WheelUp" = "window-focus-left";
          "Mod+WheelDown" = "window-focus-right";
          "Mod+Ctrl+WheelUp" = "zoom-in";
          "Mod+Ctrl+WheelDown" = "zoom-out";

          # Mídia e brilho
          "XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up"; allow_when_locked = true; };
          "XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down"; allow_when_locked = true; };
          "XF86AudioMute" = { action = "spawn noctalia msg volume-mute"; allow_when_locked = true; repeat = false; };
          "XF86AudioPlay" = { action = "spawn noctalia msg media toggle"; allow_when_locked = true; repeat = false; };
          "XF86AudioNext" = { action = "spawn noctalia msg media next"; allow_when_locked = true; };
          "XF86AudioPrev" = { action = "spawn noctalia msg media previous"; allow_when_locked = true; };
          "XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up"; allow_when_locked = true; };
          "XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down"; allow_when_locked = true; };
          "Mod+F1" = "spawn noctalia msg volume-mute";
          "Mod+F2" = "spawn noctalia msg volume-down";
          "Mod+F3" = "spawn noctalia msg volume-up";
          "Mod+F11" = "spawn noctalia msg brightness-down";
          "Mod+F12" = "spawn noctalia msg brightness-up";

          # Capturas de tela
          "Print" = { action = "spawn noctalia msg screenshot-region"; repeat = false; };
          "Shift+Print" = { action = "spawn noctalia msg screenshot-fullscreen"; repeat = false; };
          "Mod+Print" = { action = "spawn noctalia msg screenshot-window"; repeat = false; };

          # Mover e redimensionar
          "Ctrl+Shift+Up" = "window-move-by 0 -50";
          "Ctrl+Shift+Down" = "window-move-by 0 50";
          "Ctrl+Shift+Left" = "window-move-by -50 0";
          "Ctrl+Shift+Right" = "window-move-by 50 0";
          "Ctrl+Alt+K" = "window-modify-height-up -0.05";
          "Ctrl+Alt+J" = "window-modify-height-down 0.05";
          "Ctrl+Alt+H" = "window-modify-width-left -0.05";
          "Ctrl+Alt+L" = "window-modify-width-right 0.05";
        };

        window_rule = [
          { blur = true; }

          {
            match = { app_id = "^firefox$"; };
            default_workspace = "2";
            default_scrolling_extent = 1.0;
          }

          {
            match = { app_id = "^com[.]discordapp[.]Discord$"; };
            default_workspace = "3";
            default_scrolling_extent = 1.0;
          }

          {
            match = { app_id = "^foot$"; };
            opacity = 0.85;
          }

          { match = { app_id = "^(org[.]keepassxc[.]KeePassXC|keepassxc)$"; }; default_workspace = "2"; block_capture = true; }
          { match = { app_id = "^io[.]ente[.]auth$"; }; default_workspace = "2"; block_capture = true; }
          { match = { app_id = "^org[.]telegram[.]desktop$"; }; default_workspace = "3"; }
          { match = { app_id = "^org[.]jeffvli[.]feishin$"; }; default_workspace = "4"; }
          { match = { app_id = "^[Ss]team$"; }; default_workspace = "5"; }

          {
            match = { app_id = "^dev[.]noctalia[.]Noctalia$"; };
            default_floating = true;
            default_floating_size = { width = 0.6; height = 0.75; };
          }

          {
            match = { app_id = "^dev[.]noctalia[.]UmbrielSharePicker$"; };
            default_floating = true;
            default_floating_size_px = { width = 800; height = 600; };
          }

          {
            match = { app_id = "^dev[.]noctalia[.]UmbrielShortcuts$"; };
            default_floating = true;
            default_floating_size_px = { width = 940; height = 640; };
          }

          {
            match = { title = "^(Picture-in-Picture|Picture in picture)$"; };
            default_floating = true;
            default_maximize = false;
            default_position = { x = 20; y = 20; anchor = "bottom_right"; };
          }

          {
            match = { title = "^notificationtoasts_.+_desktop$"; };
            default_position = { x = 0; y = 0; anchor = "bottom_right"; };
            default_focused = false;
            default_pinned = true;
          }
        ];

        layer_rule = [
          {
            match = { namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*|window-switcher)$"; };
            blur = true;
            blur_ignore_alpha = 0.4;
            blur_popups = true;
          }

          {
            match = { namespace = "^noctalia-(notification|dock|panel|attached-panel|osd|window-switcher)$"; };
            blur_optimized = false;
          }
        ];
      };
    };
  };
}
