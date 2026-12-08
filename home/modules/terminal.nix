{ config, pkgs, ... }:

{
  # Fish Shell
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Remove mensagem inicial
    '';
    shellAliases = {
      rebuild = "git -C ~/nixos add -A && sudo nixos-rebuild switch --flake ~/nixos#nixos";
      update = "nix flake update --flake ~/nixos";
      gadd = "git add -A";
      gpush = "git push";
    };
  };

  # Yazi (Gerenciador de arquivos no terminal)
  programs.yazi = {
    enable = true;
    enableFishIntegration = true; # Permite usar 'y' para sair do Yazi já no diretório selecionado
  };

  # Dependências de visualização do Yazi
  home.packages = with pkgs; [
    ffmpegthumbnailer # Miniaturas de vídeo no Yazi
    poppler # Preview de PDF no Yazi
    fd # Busca rápida
    ripgrep # Busca dentro de arquivos
    fzf # Fuzzy finder
    zoxide # Navegação inteligente de pastas (cd turbinado)
    opencode # Agente de programação no terminal (OpenCode v2)
  ];

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };
}
