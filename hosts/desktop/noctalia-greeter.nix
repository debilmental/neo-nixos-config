{ pkgs, config, ... }:

let
  wallpaper = ../../stuff/nix-wallpaper-nineish-dark-gray.png;
  greeterUser = config.services.greetd.settings.default_session.user;
  greeterGroup =
    if config.users.users.${greeterUser}.group != "" then
      config.users.users.${greeterUser}.group
    else
      "greeter";

  # Fallback appearance for first boot / before any Noctalia sync.
  # This is seeded into /var/lib/noctalia-greeter/sync.toml only if missing,
  # so later "sync appearance" updates from the shell can override it.
  fallbackSyncToml = (pkgs.formats.toml { }).generate "noctalia-greeter-sync-fallback.toml" {
    appearance = {
      scheme = "Synced";
      theme_mode = "dark";
      corner_radius_scale = 0.0;
      font_family = "JetBrainsMono Nerd Font";
      hide_logo = false;
      password_style = "default";
      power_buttons_position = "bottom-right";
      scheme_selector_position = "top-right";

      wallpaper = {
        path = "${wallpaper}";
        fill_mode = "crop";
      };

      # Palette snapshot from Noctalia (~/.config/noctalia/colors.json).
      # Kept as a fallback only; sync.toml is updated by appearance sync.
      palette = {
        primary = "#a0cafd";
        on_primary = "#003258";
        secondary = "#bbc7db";
        on_secondary = "#253140";
        tertiary = "#d7bee4";
        on_tertiary = "#3b2948";
        error = "#ffb4ab";
        on_error = "#690005";
        surface = "#111418";
        on_surface = "#e1e2e8";
        surface_variant = "#43474e";
        on_surface_variant = "#c3c6cf";
        outline = "#8d9199";
        shadow = "#000000";
        hover = "#523f5f";
        on_hover = "#f3daff";
      };
    };
  };
in
{
  services.displayManager.noctalia-greeter = {
    enable = true;
    # Allow neo to push Noctalia appearance to the greeter without a password.
    passwordless-sync-users = [ "neo" ];

    settings = {
      keyboard = {
        layout = "us";
        numlock = true;
      };

      cursor = {
        theme = "Breeze_Light";
        size = 24;
        path = "${pkgs.kdePackages.breeze}/share/icons";
      };

      appearance = {
        # "Synced" means: use palette/appearance from sync.toml (managed by
        # Noctalia sync). No full palette is declared here so sync can update it.
        scheme = "Synced";
        theme_mode = "dark";
        corner_radius_scale = 0.0;
        font_family = "JetBrainsMono Nerd Font";
        hide_logo = false;

        wallpaper = {
          path = "${wallpaper}";
          fill_mode = "crop";
        };
      };
    };
  };

  # Seed fallback sync.toml once (only when absent). Do not overwrite on
  # activation, otherwise it would undo runtime appearance sync.
  systemd.tmpfiles.settings."10-noctalia-greeter-fallback" = {
    "/var/lib/noctalia-greeter/sync.toml"."C" = {
      argument = "${fallbackSyncToml}";
      user = greeterUser;
      group = greeterGroup;
      mode = "0640";
    };
  };
}
