{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Nix
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true; # Steam e drivers proprietários

  # Boot
  boot.loader = {
    efi.canTouchEfiVariables = true;
    grub = {
      enable = true;
      devices = [ "nodev" ];
      efiSupport = true;
      useOSProber = true; # dual-boot com Windows
    };
  };

  boot.supportedFilesystems = [ "ntfs" ];

  # Rede e localização
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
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

  # Áudio (PipeWire)
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Desktop: XFCE como fallback e Sway como sessão principal
  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
  };

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  # Flatpak: usado para o Stud (launcher de Roblox), que ainda não tem
  # pacote funcional no nixpkgs.
  services.flatpak.enable = true;

  # Steam
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Teclado: Caps Lock vira Esc e Esc vira Enter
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

  # Shell e usuário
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

  # Fontes essenciais (Waybar e Yazi)
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-color-emoji
  ];

  # Unidades NTFS compartilhadas com o Windows.
  # Não use a opção "windows_names": o ntfs3 rejeita o caractere ':' que o
  # Proton/Wine usa em dosdevices/c: e dosdevices/s:, e os jogos fecham logo
  # após mostrar "Running" (EINVAL).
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
