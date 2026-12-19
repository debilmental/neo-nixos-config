{ pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./noctalia-greeter.nix
    inputs.umbriel.nixosModules.default
    inputs.noctalia-greeter.nixosModules.default
    inputs.preload-ng.nixosModules.default
  ];

  # Nix
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    warn-dirty = false;
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
  nixpkgs.config.allowUnfree = true; # Steam and proprietary drivers

  # Boot
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      grub = {
        enable = true;
        devices = [ "nodev" ];
        efiSupport = true;
        useOSProber = false; # Dual-boot with Windows
      };
    };

    supportedFilesystems = [ "ntfs" ];

    plymouth = {
      enable = true;
      theme = "bgrt";
    };

    # Silent boot
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];
  };

  programs.fuse.userAllowOther = true;

  # Network and locale
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.firewall = rec {
    trustedInterfaces = [ "radminvpn0" ];
    allowedTCPPorts = [ 22000 ];
    allowedUDPPorts = [
      22000
      21027
    ];
    allowedTCPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
    allowedUDPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
  };
  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_BR.UTF-8";
    LC_IDENTIFICATION = "pt_BR.UTF-8";
    LC_MEASUREMENT = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
    LC_NAME = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_PAPER = "pt_BR.UTF-8";
    LC_TELEPHONE = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
  };

  # Audio (PipeWire)
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Preload-NG: learns app usage and prefetches binaries/libs into RAM.
  # NOTE: keep enabled only on HDD-backed systems; on SSD/NVMe it can add
  # unnecessary RAM/I/O pressure with little benefit.
  services.preload-ng.enable = true;

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  # Noctalia applies the GTK theme via gsettings, which needs dconf. programs.dconf.enable = true;

  # Noctalia family: Umbriel session, Noctalia shell, Luciole and Greeter.
  # Sway remains a separate session with its own config untouched.
  programs.umbriel.enable = true;

  services.gvfs.enable = true; # Luciole trash and remote folders
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  hardware.bluetooth.enable = true;

  # Flatpak is used for Stud (Roblox launcher), which has no working
  # nixpkgs package yet.
  services.flatpak.enable = true;

  programs.steam = {
    enable = true;
    # Millennium provides the CSS injection point used by Noctalia's Steam
    # community template.
    package = pkgs.steamWithMillennium;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Keyboard: Caps Lock becomes Esc and Esc becomes Enter
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main = {
        capslock = "esc";
        esc = "enter";
      };
    };
  };

  # Shell and user
  programs.fish.enable = true;

  users.users.neo = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
    ];
  };

  # Required by Waybar and Yazi
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-color-emoji
  ];

  # NTFS partitions shared with Windows.
  # Do not enable "windows_names": ntfs3 rejects the ':' that Proton/Wine uses
  # in dosdevices/c: and dosdevices/s:, making games close right after showing
  # "Running" (EINVAL).
  fileSystems =
    let
      ntfsOptions = [
        "nofail"
        "uid=1000"
        "gid=100"
        "rw"
        "user"
        "exec"
        "umask=000"
        "prealloc"
      ];
    in
    {
      "/run/media/neo/hd1000" = {
        device = "/dev/disk/by-uuid/0AFE5B2FFE5B1275";
        fsType = "ntfs3";
        options = ntfsOptions;
      };

      "/run/media/neo/ssd480" = {
        device = "/dev/disk/by-uuid/147E3DC47E3DA002";
        fsType = "ntfs3";
        options = ntfsOptions;
      };
    };

  system.stateVersion = "26.05";
}
