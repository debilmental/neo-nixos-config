{ pkgs, inputs, ... }:

{
  imports = [ inputs.areofyl-fetch.homeManagerModules.default ];

  programs.fetch = {
    enable = true;
    info = [
      "os"
      "kernel"
      "uptime"
      "display"
      "cpu"
      "gpu"
      "memory"
      "disk"
      "colors"
    ];
  };
}
