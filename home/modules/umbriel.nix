{ inputs, pkgs, ... }:

{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    settings = {
      include.files = [ "${inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default}/share/umbriel/config.toml" ];
      general.autostart = [ "noctalia" ];
      appearance = {
        corner_radius = 0;
      }; 
      layout = {
        mode = "dwindle";
        gap = 3;
      };
      input.keyboard.layout = "us";
      input.mouse.accel_profile = "flat";
      keybinds = {
        "Mod+Return" = "spawn foot";
        "Mod+E" = "spawn Luciole";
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