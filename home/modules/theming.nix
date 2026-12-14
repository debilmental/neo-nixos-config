{ pkgs, config, ... }:

{
  # Noctalia's built-in templates write only these files, so Home Manager must
  # not own them:
  #   ~/.config/gtk-3.0/noctalia.css
  #   ~/.config/gtk-4.0/noctalia.css
  #   ~/.config/qt5ct/colors/noctalia.conf
  #   ~/.config/qt6ct/colors/noctalia.conf
  #   ~/.config/btop/themes/noctalia.theme
  #   ~/.config/cava/themes/noctalia
  #
  # The managed main configs already contain the include/theme values that
  # Noctalia's apply scripts look for, so those scripts do not try to rewrite
  # read-only /nix/store symlinks.

  gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    iconTheme = {
      name = "Colloid-Dark";
      package = pkgs.colloid-icon-theme;
    };

    gtk3.extraCss = ''
      @import url("noctalia.css");
    '';

    # Home Manager 26.05 defaults gtk4.theme to null, so opt in explicitly.
    gtk4.theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    gtk4.extraCss = ''
      @import url("noctalia.css");
    '';
  };

  qt = {
    enable = true;

    platformTheme = {
      name = "qtct";
      package = [
        pkgs.libsForQt5.qt5ct
        pkgs.qt6Packages.qt6ct
      ];
    };

    # Noctalia writes the palettes to ~/.config/qt{5,6}ct/colors/noctalia.conf.
    # Point qt5ct/qt6ct at them so Qt apps follow the wallpaper colors.
    qt5ctSettings.Appearance = {
      style = "Fusion";
      custom_palette = true;
      color_scheme_path = "${config.xdg.configHome}/qt5ct/colors/noctalia.conf";
    };

    qt6ctSettings.Appearance = {
      style = "Fusion";
      custom_palette = true;
      color_scheme_path = "${config.xdg.configHome}/qt6ct/colors/noctalia.conf";
    };
  };

  programs.cava = {
    enable = true;

    # Noctalia's cava template writes ~/.config/cava/themes/noctalia and then
    # ensures this exact line exists. Keep the assignment quoted so the hook
    # sees it as already applied.
    settings.color.theme = ''"noctalia"'';
  };

  programs.btop = {
    enable = true;

    # Preserve the current btop preferences. The noctalia theme itself is
    # generated to ~/.config/btop/themes/noctalia.theme and is deliberately
    # not managed by Home Manager.
    settings = {
      color_theme = "noctalia";
      theme_background = false;
      truecolor = true;
      force_tty = false;
      disable_presets = "Off";
      presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
      vim_keys = true;
      disable_mouse = false;
      rounded_corners = false;
      terminal_sync = true;
      graph_symbol = "braille";
      graph_symbol_cpu = "default";
      graph_symbol_gpu = "default";
      graph_symbol_mem = "default";
      graph_symbol_net = "default";
      graph_symbol_proc = "default";
      shown_boxes = "cpu mem net proc";
      update_ms = 2000;
      proc_sorting = "memory";
      proc_reversed = false;
      proc_tree = false;
      proc_colors = true;
      proc_gradient = true;
      proc_per_core = false;
      proc_mem_bytes = true;
      proc_cpu_graphs = true;
      proc_info_smaps = false;
      proc_left = false;
      proc_filter_kernel = false;
      proc_follow_detailed = true;
      proc_aggregate = false;
      proc_tree_auto_collapse = 0;
      keep_dead_proc_usage = false;
      cpu_graph_upper = "Auto";
      cpu_graph_lower = "Auto";
      show_gpu_info = "Auto";
      cpu_invert_lower = true;
      cpu_single_graph = false;
      cpu_bottom = false;
      show_uptime = true;
      show_cpu_watts = true;
      check_temp = true;
      cpu_sensor = "Auto";
      show_coretemp = true;
      cpu_core_map = "";
      temp_scale = "celsius";
      base_10_sizes = false;
      show_cpu_freq = true;
      freq_mode = "first";
      clock_format = "%X";
      background_update = true;
      custom_cpu_name = "";
      disks_filter = "";
      mem_graphs = true;
      mem_below_net = false;
      zfs_arc_cached = true;
      show_swap = true;
      swap_disk = true;
      show_disks = true;
      only_physical = true;
      use_fstab = true;
      zfs_hide_datasets = false;
      disk_free_priv = false;
      show_io_stat = true;
      io_mode = false;
      io_graph_combined = false;
      io_graph_speeds = "";
      swap_upload_download = false;
      net_download = 100;
      net_upload = 100;
      net_auto = true;
      net_sync = true;
      net_iface = "";
      base_10_bitrate = "Auto";
      show_battery = true;
      selected_battery = "Auto";
      show_battery_watts = true;
      log_level = "WARNING";
      save_config_on_exit = true;
      nvml_measure_pcie_speeds = true;
      rsmi_measure_pcie_speeds = true;
      gpu_mirror_graph = true;
      shown_gpus = "nvidia amd intel apple";
      custom_gpu_name0 = "";
      custom_gpu_name1 = "";
      custom_gpu_name2 = "";
      custom_gpu_name3 = "";
      custom_gpu_name4 = "";
      custom_gpu_name5 = "";
    };
  };
}
