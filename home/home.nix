{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./modules/foot.nix
    ./modules/fsel.nix
    ./modules/librewolf.nix
    ./modules/sway.nix
    ./modules/terminal.nix
    ./modules/vis.nix
    ./modules/yazi.nix
    ./modules/waybar.nix
  ];

  # Keep a backup instead of failing when a file is already unmanaged.
  home.backupFileExtension = "hm-backup";

  home.username = "neo";
  home.homeDirectory = "/home/neo";

  home.sessionVariables = {
    EDITOR = "vis";
    VISUAL = "vis";
  };

  home.packages = with pkgs; [
    git
    vesktop
    heroic
    inkscape
    kdePackages.kdenlive

    # YouTube Music: cliente desktop nativo (ytm-rs, binário pré-compilado do release)
    # e cliente TUI (ytm-player).
    (pkgs.callPackage ../pkgs/ytm-rs-bin.nix { })
    inputs.ytm-player.packages.${pkgs.stdenv.hostPlatform.system}.ytm-player-full
    inputs.radmin-vpn-linux.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Wayland / Sway
    # foot é habilitado em modules/foot.nix (programs.foot)
    btop
    grim # Captura de tela
    slurp # Seleção de área para print
    wl-clipboard # Copiar/colar no Wayland
    pavucontrol # Controle de volume gráfico

    # Minecraft: fork do Prism com conta offline e Ely.by integrado.
    (pkgs.callPackage ../pkgs/freesmlauncher.nix { })
  ];
  
  programs.home-manager.enable = true;
  home.stateVersion = "26.05"; # Mesma versão do configuration.nix
}
