{ config, pkgs, ... }:

{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.kdePackages.breeze;
    name = "Breeze_Light";
    size = 24;
  };

  wayland.windowManager.sway = {
    enable = true;
    checkConfig = false; # Evita falha no build por caminhos do home/wallpaper
    config = rec {
      modifier = "Mod4";
      terminal = "foot";
      menu = "foot --title launcher -e fsel";

      # Deixe comentado até ter uma imagem real no caminho escolhido:
      # output."*" = {
      #   bg = "/home/neo/Imagens/wallpaper.jpg fill";
      # };

      #input."type:keyboard" = {
      #  xkb_layout = "br";
      #  xkb_variant = "abnt2";
      #};

      input = {
        "type:pointer" = {
          accel_profile = "flat";
          pointer_accel = "0";
          };
        };

      bars = [{ command = "waybar"; }];

      keybindings = pkgs.lib.mkOptionDefault {
        "${modifier}+d" = "exec ${menu}";
        "${modifier}+Return" = "exec ${terminal}";
        "${modifier}+q" = "kill";
        "Print" = "exec grim -g \"$(slurp)\" - | wl-copy";
      };
    };
    extraConfig = ''
      for_window [app_id="launcher"] floating enable, resize set 600 400, border pixel 2
    '';
  };

  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        modules-left = [ "sway/workspaces" "sway/mode" ];
        modules-center = [ "clock" ];
        modules-right = [ "pulseaudio" "network" "cpu" "memory" "tray" ];
        clock = {
          format = "{:%d/%m %H:%M}";
        };
      };
    };
  };

  home.packages = [ pkgs.fsel ];
  services.mako.enable = true;
}
