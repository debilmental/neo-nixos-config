{ pkgs, ... }:

let
  powerMenu = pkgs.writeText "waybar-power-menu.xml" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <interface>
      <object class="GtkMenu" id="menu">
        <child>
          <object class="GtkMenuItem" id="suspend">
            <property name="label">Suspend</property>
          </object>
        </child>
        <child>
          <object class="GtkMenuItem" id="reboot">
            <property name="label">Restart</property>
          </object>
        </child>
        <child>
          <object class="GtkMenuItem" id="shutdown">
            <property name="label">Power off</property>
          </object>
        </child>
      </object>
    </interface>
  '';
in
{
  # A Nerd Font is kept for bar icons; the UI font is set by Sway.
  home.packages = [
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.pavucontrol
  ];

  programs.waybar = {
    enable = true;

    settings.mainBar = {
      layer = "top";
      position = "top";
      margin-top = 0;
      margin-left = 0;
      margin-right = 0;
      spacing = 2;

      modules-left = [
        "sway/workspaces"
      ];
      modules-center = [ "clock" ];
      modules-right = [
        "tray"
        "cpu"
        "memory"
        "pulseaudio"
        "custom/power"
      ];

      "sway/workspaces" = {
        "all-outputs" = true;
        "format" = "{name}";
        "persistent_workspaces" = {
          "1" = [ ];
          "2" = [ ];
          "3" = [ ];
          "4" = [ ];
          "5" = [ ];
        };
      };

      clock = {
        format = "{:%H:%M}";
        format-alt = "{:%a, %d %b %Y}";
        tooltip-format = "<tt>{calendar}</tt>";
        calendar = {
          mode = "month";
          mode-alt = "year";
          format = {
            months = "<span color='#efbe71'><b>{}</b></span>";
            days = "<span color='#D8CCB4'><b>{}</b></span>";
            today = "<span color='#0f0f0f' background='#efbe71'><b>{}</b></span>";
          };
        };
      };

      tray = {
        icon-size = 16;
        spacing = 10;
      };

      cpu = {
        format = " {usage}%";
        tooltip = false;
      };

      memory = {
        format = " {}%";
      };

      pulseaudio = {
        scroll-step = 2;
        format = "{icon} {volume}%";
        format-bluetooth = "{volume}% {icon} {format_source}";
        format-bluetooth-muted = " {icon} {format_source}";
        format-muted = " {format_source}";
        format-source = "";
        format-source-muted = "";
        format-icons = {
          headphone = "";
          hands-free = "";
          headset = "";
          phone = "";
          portable = "";
          car = "";
          default = [
            ""
            ""
            ""
          ];
        };
        on-click = "pavucontrol";
      };

      "custom/power" = {
        format = "⏻ ";
        tooltip = false;
        menu = "on-click";
        menu-file = "${powerMenu}";
        menu-actions = {
          suspend = "systemctl suspend";
          reboot = "systemctl reboot";
          shutdown = "systemctl poweroff";
        };
      };
    };

    style = ''
      @define-color black #0f0f0f;
      @define-color gray-0 #131414;
      @define-color gray-1 #1D1F1E;
      @define-color gray-2 #272A28;
      @define-color gray-3 #3A3F3C;
      @define-color gray-4 #585F5A;
      @define-color gray-5 #6B746E;
      @define-color gray-6 #878E7A;
      @define-color gray-7 #999C8B;
      @define-color gray-8 #B6B69A;
      @define-color gray-9 #D8CCB4;
      @define-color gray-10 #E3DAC9;
      @define-color white #F9EEE5;
      @define-color light-yellow #efbe71;
      @define-color yellow #ef944d;

      * {
        border-radius: 0px;
        font-family: "JetBrainsMono Nerd Font";
        font-weight: 600;
        font-size: 16px;
        margin: 0px;
      }

      window#waybar {
        background-color: @black;
        border: 2px solid @black;
        border-radius: 0px;
      }

      #workspaces, #tags {
        border: none;
        background: @black;
        box-shadow: none;
        text-shadow: none;
        padding: 0px;
        margin-bottom: 2px;
      }

      #workspaces button, #tags button {
        border: none;
        border-radius: 0px;
        background: @gray-1;
        box-shadow: none;
        text-shadow: none;
        padding: 2px 8px;
        margin: 0px;
        color: @light-yellow;
      }

      #workspaces button:hover, #tags button:hover {
        border: none;
        background: @gray-2;
        font-weight: 600;
        color: @light-yellow;
      }

      #workspaces button.active, #workspaces button.focused, #tags button.active, #tags button.focused {
        border: none;
        background: @yellow;
        color: @black;
        padding: 2px 16px;
      }

      #workspaces button.active:hover, #workspaces button.focused:hover, #tags button.active:hover, #tags button.focused:hover {
        border: none;
        background: @light-yellow;
        color: @black;
        padding: 2px 16px;
      }

      #mode {
        padding: 0 8px;
        margin: 0 2px;
        background: @gray-2;
        color: @light-yellow;
      }

      #clock, #cpu, #pulseaudio, #memory, #tray, #custom-power {
        border: none;
        background: transparent;
        box-shadow: none;
        text-shadow: none;
        padding: 0 6px;
        margin: 0 1px;
        color: @white;
      }

      #clock:hover, #cpu:hover, #pulseaudio:hover, #memory:hover, #tray:hover, #custom-power:hover {
        background: @gray-2;
        color: @light-yellow;
      }
    '';
  };
}
