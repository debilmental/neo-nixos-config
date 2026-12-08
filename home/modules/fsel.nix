{ pkgs, ... }:

{
  home.packages = [ pkgs.fsel ];

  # Entrada para o player TUI aparecer no fsel (o ytm-rs já instala a sua).
  xdg.desktopEntries.ytm = {
    name = "ytm";
    genericName = "YouTube Music (TUI)";
    comment = "YouTube Music client no terminal";
    exec = "ytm";
    terminal = true;
    categories = [
      "AudioVideo"
      "Audio"
      "Player"
    ];
    icon = "audio-x-generic";
    settings.Keywords = "youtube;music;ytm;player;tui;terminal;";
  };

  # daccfiles fsel config, with foot kept as the terminal launcher.
  xdg.configFile."fsel/config.toml".text = ''
    # Default values
    highlight_color = "Yellow"
    cursor = "█"
    terminal_launcher = "foot -e"
    hard_stop = false

    # UI Customization
    rounded_borders = false

    # Border Colors (individual colors for each panel)
    main_border_color = "White"      # Border color for the main info panel (top)
    apps_border_color = "White"      # Border color for the apps list panel (middle)
    input_border_color = "White"     # Border color for the input panel (bottom)

    # Text Colors (non-highlighted text in each panel)
    main_text_color = "White"        # Text color for the main info panel
    apps_text_color = "White"        # Text color for the apps list
    input_text_color = "White"       # Text color for the input field

    # Fancy Mode - Show selected app info in panel titles
    fancy_mode = true               # When true: "Apps" becomes selected app name, "Gyr" becomes app description

    # Header title color (for panel border titles)
    header_title_color = "Green" # Color for all panel header titles

    # Layout Configuration (percentages and sizes)
    title_panel_height_percent = 30  # Height of top panel as percentage (10-70%)
    input_panel_height = 3           # Height of input panel in lines (1-10)
    # Note: Apps panel gets the remaining space automatically
  '';
}
