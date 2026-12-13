{ pkgs, ... }:

{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Disable the greeting
    '';
    shellAliases = {
      rebuild = "git -C ~/nixos add -A && sudo nixos-rebuild switch --flake ~/nixos#nixos";
      update = "nix flake update --flake ~/nixos";
      gadd = "git add -A";
      gpush = "git push";
    };
  };

  # Yazi preview and search dependencies
  home.packages = with pkgs; [
    ffmpegthumbnailer
    poppler
    fd
    ripgrep
    fzf
    zoxide
    opencode
  ];

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };
}
