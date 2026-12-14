{ pkgs, inputs, ... }:

{
  imports = [
    ./modules/foot.nix
    ./modules/fsel.nix
    ./modules/kitty.nix
    ./modules/librewolf.nix
    ./modules/luciole.nix
    ./modules/noctalia.nix
    ./modules/nvim.nix
    ./modules/sway.nix
    ./modules/terminal.nix
    ./modules/theming.nix
    ./modules/umbriel.nix
    ./modules/waybar.nix
    ./modules/yazi.nix
  ];

  # Keep a backup instead of failing when a file is already unmanaged.
  home.backupFileExtension = "hm-backup";

  home.username = "neo";
  home.homeDirectory = "/home/neo";

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  services.kdeconnect = {
    enable = true;
    indicator = true; # Optional: adds the system tray icon (useful on WMs/bars with tray support)
  };

  home.packages = with pkgs; [
    git
    vesktop
    heroic
    inkscape
    kdePackages.kdenlive

    glib   # Provides gdbus, which the plugin needs to talk to kdeconnectd
    sshfs  # Required for the "Browse files" button
    fuse3  # Required by sshfs to mount the filesystem

    # YouTube Music: native desktop client (ytm-rs) and TUI client (ytm-player).
    (callPackage ../pkgs/ytm-rs-bin.nix { })
    inputs.ytm-player.packages.${stdenv.hostPlatform.system}.ytm-player-full
    inputs.radmin-vpn-linux.packages.${stdenv.hostPlatform.system}.default

    # Wayland / Sway
    grim
    slurp
    wl-clipboard
    pavucontrol

    # Minecraft: Prism fork with offline accounts and integrated Ely.by.
    (callPackage ../pkgs/freesmlauncher.nix { })
  ];

  programs.home-manager.enable = true;
  home.stateVersion = "26.05"; # Must match configuration.nix
}
