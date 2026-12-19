{ pkgs, ... }:

let
  fisher = pkgs.fetchFromGitHub {
    owner = "jorgebucaran";
    repo = "fisher";
    rev = "4.4.8";
    hash = "sha256-Sf671UGOQXtOMrqoEOIBG5TCt0p5fd+aKGF2ExImbbs=";
  };
in
{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Disable the greeting
    '';

    # Plugins managed declaratively via Home Manager (Nix-native).
    # fisher is also installed so you can manage plugins imperatively if you want.
    plugins = [
      {
        name = "fisher";
        src = fisher;
      }
      {
        name = "pure";
        src = pkgs.fishPlugins.pure.src;
      }
      {
        name = "z";
        src = pkgs.fishPlugins.z.src;
      }
      {
        name = "done";
        src = pkgs.fishPlugins.done.src;
      }
    ];

    shellAliases = {
      rebuild = "git -C ~/nixos add -A && sudo nixos-rebuild switch --flake ~/nixos#nixos";
      update = "nix flake update --flake ~/nixos";
      gadd = "git add -A";
      gpush = "git push";
      gcommit = "git commit -m";
      d = "nvim -c Dired";
      o = "nvim -c Oil";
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
    libnotify # needed by fish done plugin for desktop notifications
  ];

  # zoxide kept available, but fish integration is disabled to avoid conflicting
  # with the jethrokuan/z fish plugin you requested (both provide a `z` command).
  programs.zoxide = {
    enable = true;
    enableFishIntegration = false;
  };
}
