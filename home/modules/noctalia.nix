{ inputs, ... }:

let
  # Keep the wallpaper in the repo so the declarative config does not depend on
  # the file living in ~/Pictures.
  wallpaper = ../../stuff/nix-wallpaper-nineish-dark-gray.png;
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;

    # Exported from `~/.local/state/noctalia/settings.toml` with:
    #   noctalia config export merged
    # The runtime GUI still writes overrides to the state directory, so this
    # file stays a clean declarative baseline.
    settings = {
      bar.default = {
        capsule_radius = 0;
        compositor_blur = false;
        concave_edge_corners = false;
        end = [
          "cat"
          "tray"
          "widget"
          "bar"
          "notifications"
          "clipboard"
          "network"
          "bluetooth"
          "volume"
          "control-center"
          "session"
        ];
        margin_ends = "0%";
        radius = 0;
        scale = 1.1;
        shadow = false;
        start = [
          "launcher"
          "wallpaper"
          "workspaces"
          "media"
        ];
        widget_spacing = 12;
      };

      control_center = {
        hidden_tabs = [
          "network"
          "bluetooth"
        ];
        shortcuts = [
          { type = "caffeine"; }
          { type = "nightlight"; }
          { type = "notification"; }
          { type = "power_profile"; }
        ];
      };

      desktop_widgets.enabled = false;

      lockscreen_widgets = {
        enabled = false;
        schema_version = 2;
        widget_order = [ "lockscreen-login-box@HDMI-A-1" ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget."lockscreen-login-box@HDMI-A-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 683.0;
          cy = 586.0;
          output = "HDMI-A-1";
          placement_height = 768.0;
          placement_width = 1366.0;
          rotation = 0.0;
          type = "login_box";

          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
        };
      };

      notification.newest_on_edge = true;

      plugins.enabled = [
        "noctalia/umbriel-companion"
        "thaer99ob/default-apps"
        "dotnetrob/cat"
      ];

      shell = {
        button_borders = false;
        card_borders = false;
        corner_radius_scale = 0.0;
        input_borders = false;
        show_close_buttons = false;

        launcher = {
          categories = false;
          layout = "simple";
        };

        window_switcher = {
          mru = true;
          show_count = false;
        };
      };

      theme = {
        builtin = "Ayu";
        community_palette = "Oxide";
        mode = "dark";
        pure_black_dark = false;
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";

        templates = {
          enable_builtin_templates = true;
          # Verified against Noctalia 5.7.0's assets/templates/builtin.toml.
          # GTK is split into gtk3/gtk4; there is no template named "gtk".
          # "neovim" is NOT a built-in template in 5.7.0, so we generate the
          # palette file that noctalia.nvim expects via a user template below.
          builtin_ids = [
            "btop"
            "cava"
            "gtk3"
            "gtk4"
            "kcolorscheme"
            "kitty"
            "luciole"
            "pywalfox"
            "qt"
            "umbriel"
          ];

          enable_community_templates = true;
          # Steam is a community template in 5.7.0, not a built-in one.
          community_ids = [
            "pywalfox"
            "blender"
            "gimp"
            "steam"
          ];

          # Noctalia 5.7.0 has no built-in neovim template. noctalia.nvim reads
          # a token-style JSON palette from ~/.config/noctalia/colors.json by
          # default, so we render that file from the active Noctalia palette.
          user = {
            neovim = {
              input_path = "${./templates/noctalia-nvim-colors.json}";
              output_path = "$XDG_CONFIG_HOME/noctalia/colors.json";
            };
          };
        };
      };

      wallpaper = {
        edge_smoothness = 0;
        fill_color = "#000000";
        fill_mode = "center";
        transition = [
          "disc"
          "pixel"
        ];
        transition_duration = 1100;
        default.path = "${wallpaper}";
        last.path = "${wallpaper}";
        monitors."HDMI-A-1".path = "${wallpaper}";
      };

      widget = {
        bar.type = "noctalia/umbriel-companion:bar";

        cat = {
          show_cpu_percent = true;
          type = "dotnetrob/cat:cat";
        };

        keyboard_layout.show_label = false;
        network.show_label = false;

        tray = {
          drawer = true;
          glyph_position = "after";
          match_adjacent_spacing = true;
        };

        workspaces = {
          capsule_padding = 25;
          focused_color = "tertiary";
          show_labels = false;
        };
      };
    };
  };
}
