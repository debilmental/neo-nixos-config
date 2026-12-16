{ inputs, pkgs, ... }:

{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    settings = {
      output."LG Electronics LG TV 0x01010101" = {
        mode = "1920x1080@120";
        # Fixed named workspaces (not dynamic). This Umbriel build expects
        # workspaces under output.<name>, not a top-level `workspaces` key.
        workspaces = [ "1" "2" "3" "4" "5" "6" "7" "8" "9" ];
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
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+Shift+9" = "window-move-to-workspace 9";
      };
    };
  };
}
