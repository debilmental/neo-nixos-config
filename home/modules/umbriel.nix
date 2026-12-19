{ inputs, pkgs, ... }:

{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    settings = {
      output."LG Electronics LG TV 0x01010101" = {
        mode = "1920x1080@120";
        scale = 1.5;
        # Fixed named workspaces (not dynamic). This Umbriel build expects
        # workspaces under output.<name>, not a top-level `workspaces` key.
        workspaces = "global";
      };
      include = {
        files = [
          "${inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default}/share/umbriel/config.toml"
        ];
        # Noctalia writes ~/.config/umbriel/noctalia.toml. Keep it optional so
        # Umbriel still starts before the first template application.
        optional.files = [ "noctalia.toml" ];
      };
      general.autostart = [ "noctalia" ];
      appearance = {
        corner_radius = 0;
        border_width = 3;
      };
      layout = {
        mode = "dwindle";
        gap = 3;
      };
      input.keyboard.layout = "us";
      input.mouse.accel_profile = "flat";

      keybinds = {
        "Mod+Return" = "spawn kitty";
        "Mod+E" = "spawn luciole";
        "Mod+Shift+M" = "workspace-set-layout toggle";
        "Alt+Tab" = "spawn noctalia msg window-switcher hold";
        "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
        "Mod+Slash" = "cheatsheet-open";
        "Mod+D" = "spawn noctalia msg panel-toggle launcher";
        "Mod" = "overview-toggle";
        "Mod+O" = "overview-toggle spread";
        "Mod+WheelUp" = "workspace-previous";
        "Mod+WheelDown" = "workspace-next";

        # Gamma-based brightness (for TVs / displays without DDC backlight).
        "XF86MonBrightnessUp" = "spawn tv-brightness up";
        "XF86MonBrightnessDown" = "spawn tv-brightness down";

        # Move windows (vim motions + Shift)
        "Mod+Shift+H" = "column-move-left";
        "Mod+Shift+J" = "window-move-down";
        "Mod+Shift+K" = "window-move-up";
        "Mod+Shift+L" = "column-move-right";

        # Resize windows (vim motions + Ctrl)
        "Mod+Ctrl+H" = "window-modify-primary-extent -0.02";
        "Mod+Ctrl+J" = "window-modify-secondary-extent -0.02";
        "Mod+Ctrl+K" = "window-modify-secondary-extent +0.02";
        "Mod+Ctrl+L" = "window-modify-primary-extent +0.02";

        # Named workspaces (Hyprland-style)
        "Mod+1" = "workspace-switch --create 1";
        "Mod+2" = "workspace-switch --create 2";
        "Mod+3" = "workspace-switch --create 3";
        "Mod+4" = "workspace-switch --create 4";
        "Mod+5" = "workspace-switch --create 5";
        "Mod+6" = "workspace-switch --create 6";
        "Mod+7" = "workspace-switch --create 7";
        "Mod+8" = "workspace-switch --create 8";
        "Mod+9" = "workspace-switch --create 9";
        "Mod+Shift+1" = "window-move-to-workspace 1 --create";
        "Mod+Shift+2" = "window-move-to-workspace 2 --create";
        "Mod+Shift+3" = "window-move-to-workspace 3 --create";
        "Mod+Shift+4" = "window-move-to-workspace 4 --create";
        "Mod+Shift+5" = "window-move-to-workspace 5 --create";
        "Mod+Shift+6" = "window-move-to-workspace 6 --create";
        "Mod+Shift+7" = "window-move-to-workspace 7 --create";
        "Mod+Shift+8" = "window-move-to-workspace 8 --create";
        "Mod+Shift+9" = "window-move-to-workspace 9 --create";
      };
    };
  };
}
