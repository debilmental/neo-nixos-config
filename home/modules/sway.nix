{ config, pkgs, ... }:

let
  # Referenciado direto do repositório: o Nix copia para o store, então o
  # wallpaper também existe durante a checagem do sway no build.
  wallpaper = ../../stuff/nix-wallpaper-nineish-dark-gray.png;

in
{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.kdePackages.breeze;
    name = "Breeze_Light";
    size = 24;
  };

  gtk = {
    enable = true;
    theme = {
      name = "Colloid-Dark";
      package = pkgs.colloid-gtk-theme;
      };
      iconTheme = {
        name = "Colloid-Dark";
        package = pkgs.colloid-icon-theme;
    };
  };

  wayland.windowManager.sway = {
    enable = true;
    config = rec {
      modifier = "Mod4";
      terminal = "foot";
      # app-id próprio para a regra de janela flutuante abaixo funcionar.
      menu = "foot --app-id=launcher --title=launcher -e fsel --detach";

      output."*" = {
        bg = "${wallpaper} fill";
      };

      #input."type:keyboard" = {
      #  xkb_layout = "br";
      #  xkb_variant = "abnt2";
      #};

      input."type:pointer" = {
        accel_profile = "flat";
        pointer_accel = "0";
      };

      fonts = {
        names = [ "JetBrainsMono Nerd Font" ];
        size = 10.0;
      };

      gaps = {
        inner = 2;
        outer = 2;
      };

      window = {
        border = 2;
        titlebar = false;
      };
      floating = {
        border = 2;
        titlebar = false;
      };

      colors = {
        background = "#141514";
        focused = {
          border = "#ef944d";
          childBorder = "#ef944d";
          background = "#141514";
          text = "#f4decd";
          indicator = "#ef944d";
        };
        focusedInactive = {
          border = "#1e1f1e";
          childBorder = "#1e1f1e";
          background = "#141514";
          text = "#f4decd";
          indicator = "#1e1f1e";
        };
        unfocused = {
          border = "#1e1f1e";
          childBorder = "#1e1f1e";
          background = "#141514";
          text = "#f4decd";
          indicator = "#1e1f1e";
        };
        urgent = {
          border = "#f16e65";
          childBorder = "#f16e65";
          background = "#141514";
          text = "#f4decd";
          indicator = "#f16e65";
        };
        placeholder = {
          border = "#1e1f1e";
          childBorder = "#1e1f1e";
          background = "#141514";
          text = "#f4decd";
          indicator = "#1e1f1e";
        };
      };

      bars = [ { command = "waybar"; } ];

      keybindings = pkgs.lib.mkOptionDefault {
        "${modifier}+d" = "exec ${menu}";
        "${modifier}+Return" = "exec ${terminal}";
        "${modifier}+q" = "kill";
        "Print" = "exec grim -g \"$(slurp)\" - | wl-copy";
      };
    };
    extraConfig = ''
      # fsel abre flutuando no centro da tela.
      for_window [app_id="launcher"] floating enable, resize set 900 600, move position center, border pixel 2

      # pavucontrol abre flutuando (app_id no Wayland, class no XWayland).
      for_window [app_id="pavucontrol"] floating enable, resize set 800 600, move position center, border pixel 2
      for_window [class="pavucontrol"] floating enable, resize set 800 600, move position center, border pixel 2
    '';
  };
  services.mako.enable = true;
}
