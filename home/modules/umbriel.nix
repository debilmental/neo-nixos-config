{ inputs, pkgs, ... }:

{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    settings = {
      output."HDMI-A-1".workspaces = 9;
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
      };
    };
  };
}
