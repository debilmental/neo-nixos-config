{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Habilitar Flakes e o novo CLI do Nix
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true; # Necessário para Steam e drivers proprietários

  # Bootloader (GRUB)
  boot.loader = {
    efi.canTouchEfiVariables = true;
    grub = {
      enable = true;
      devices = [ "nodev" ];
      efiSupport = true;
      useOSProber = true; # Útil caso tenha dual-boot com Windows
    };
  };

  # Rede e Localização (ajuste conforme necessário)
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


  # Áudio (PipeWire - essencial para Sway, Steam e Vesktop)
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Manter o XFCE temporariamente como fallback e usar LightDM
  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
  };

  # Habilitar Sway no sistema (configura xdg-desktop-portal e segurança)
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  # Steam (com otimizações de jogos)
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Shell Fish
  programs.fish.enable = true;

  # Usuário
  users.users.neo = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [ "networkmanager" "wheel" "video" ];
  };

  # Fontes essenciais (para Waybar e Yazi exibirem ícones)
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-color-emoji
  ];

  #PROS MEUS DRIVES POR ENQUANTO
  # Enable read/write support for Windows NTFS drives
  boot.supportedFilesystems = [ "ntfs" ];

  fileSystems."/run/media/neo/hd1000" = {
    device = "/dev/disk/by-uuid/0AFE5B2FFE5B1275";
    fsType = "ntfs3";
    options = [
      "nofail"
      "uid=1000"
      "gid=100"
      "rw"
      "user"
      "exec"
      "umask=000"
      "windows_names"
      "prealloc"
    ];
  };

  fileSystems."/run/media/neo/ssd480" = {
    device = "/dev/disk/by-uuid/147E3DC47E3DA002";
    fsType = "ntfs3";
    options = [
      "nofail"
      "uid=1000"
      "gid=100"
      "rw"
      "user"
      "exec"
      "umask=000"
      "windows_names"
      "prealloc"
    ];
  };


  system.stateVersion = "26.05"; # Mantenha a versão que veio no seu configuration.nix original!
}
