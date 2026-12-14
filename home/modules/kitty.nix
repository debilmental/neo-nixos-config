{ ... }:

{
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    settings = {
      window_padding_width = 8;
      cursor_shape = "beam";
      cursor_beam_thickness = 2;
      cursor_trail = 3;
      cursor_trail_decay = "0.1 0.4";
      confirm_os_window_close = 0;
    };
    # Noctalia's kitty template writes the palette to
    # ~/.config/kitty/themes/noctalia.conf. Keep that file unmanaged and only
    # include it from the Home-Manager-managed kitty.conf.
    extraConfig = ''
      include themes/noctalia.conf
    '';
  };
}
