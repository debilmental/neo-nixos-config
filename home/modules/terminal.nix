{ config, pkgs, ... }:

{
  # Fish Shell
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Remove mensagem inicial
    '';
    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos#nixos";
      update = "nix flake update --flake ~/nixos";
    };
  };

  # Yazi (Gerenciador de arquivos no terminal)
  programs.yazi = {
    enable = true;
    enableFishIntegration = true; # Permite usar 'y' para sair do Yazi já no diretório selecionado
  };

  # Editor Vis e dependências de visualização do Yazi
  home.packages = with pkgs; [
    vis
    ffmpegthumbnailer # Miniaturas de vídeo no Yazi
    poppler           # Preview de PDF no Yazi
    fd                # Busca rápida
    ripgrep           # Busca dentro de arquivos
    fzf               # Fuzzy finder
    zoxide            # Navegação inteligente de pastas (cd turbinado)
  ];

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };
}
