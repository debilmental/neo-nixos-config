{ pkgs, ... }:

let
  # Gamma-based brightness control for displays that don't support DDC/backlight
  # (e.g. TVs). wl-gammarelay-rs exposes a DBus API; we wrap it in small commands.
  tv-brightness = pkgs.writeShellScriptBin "tv-brightness" ''
    set -euo pipefail

    action="''${1:-}"

    get() {
      ${pkgs.systemd}/bin/busctl --user get-property rs.wl-gammarelay / rs.wl.gammarelay Brightness 2>/dev/null \
        | ${pkgs.gawk}/bin/awk '{print $2}'
    }

    set_brightness() {
      ${pkgs.systemd}/bin/busctl --user -- set-property rs.wl-gammarelay / rs.wl.gammarelay Brightness d "$1" >/dev/null
    }

    current="$(get)"
    if [ -z "$current" ]; then
      echo "wl-gammarelay-rs is not running (start graphical session or run: systemctl --user start wl-gammarelay-rs)" >&2
      exit 1
    fi

    case "$action" in
      up)
        new="$(${pkgs.gawk}/bin/awk "BEGIN { v=$current + 0.05; if (v > 1.0) v=1.0; printf \"%.2f\", v }")"
        set_brightness "$new"
        ;;
      down)
        new="$(${pkgs.gawk}/bin/awk "BEGIN { v=$current - 0.05; if (v < 0.1) v=0.1; printf \"%.2f\", v }")"
        set_brightness "$new"
        ;;
      set)
        value="''${2:-1.0}"
        set_brightness "$value"
        ;;
      get)
        echo "$current"
        ;;
      *)
        echo "usage: tv-brightness {up|down|set <value>|get}" >&2
        exit 2
        ;;
    esac
  '';
in
{
  home.packages = [
    pkgs.wl-gammarelay-rs
    tv-brightness
  ];

  # Runs the gamma relay daemon for Wayland sessions so brightness can be
  # controlled via DBus (works on TVs where brightnessctl/DDC doesn't).
  systemd.user.services.wl-gammarelay-rs = {
    Unit = {
      Description = "wl-gammarelay-rs (gamma-based brightness control)";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.wl-gammarelay-rs}/bin/wl-gammarelay-rs";
      Restart = "on-failure";
      RestartSec = 1;
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
