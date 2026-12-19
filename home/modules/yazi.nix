{ inputs, pkgs, ... }:

{
  imports = [
    inputs.nix-yazi-plugins.legacyPackages.x86_64-linux.homeManagerModules.default
  ];

  programs.yazi = {
    enable = true;
    enableFishIntegration = true; # 'y' exits into the selected directory
    settings = {
      mgr = {
        show_hidden = false;
        show_symlink = true;
      };
      opener = {
        edit = [
          {
            run = "nvim %s";
            desc = "$EDITOR";
            for = "unix";
            block = true;
          }
        ];
      };
    };

    yaziPlugins = {
      enable = true;
      plugins = {
        copy-file-contents.enable = true;
        #       full-border.enable = true;

        #       relative-motions = {
        #         enable = true;
        #         show_numbers = "relative_absolute";
        #         show_motion = true;
        #       };
      };
    };
  };
}
