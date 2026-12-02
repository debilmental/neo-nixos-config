{ config, pkgs, ... }:

{
  imports = [
    ./modules/sway.nix
    ./modules/terminal.nix
  ];

  home.username = "neo";
  home.homeDirectory = "/home/neo";

  home.packages = with pkgs; [
    git
    librewolf
    vesktop
    # Recomendações essenciais para Wayland/Sway:
    foot           # Terminal nativo Wayland ultrarrápido (padrão do Sway)
    grim           # Captura de tela
    slurp          # Seleção de área para print
    wl-clipboard   # Copiar/colar no Wayland
    mako           # Daemon de notificações leve
    pavucontrol    # Controle de volume gráfico
  ];

  programs.home-manager.enable = true;
  home.stateVersion = "26.05"; # Mesma versão do configuration.nix
}
