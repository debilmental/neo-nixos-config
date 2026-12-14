{ inputs, ... }:

{
  imports = [ inputs.luciole.homeModules.default ];

  # The module only writes ~/.config/luciole/config.toml when `settings` is
  # non-empty. Noctalia owns ~/.config/luciole/colors.toml, so leave that file
  # out of Home Manager entirely.
  programs.luciole.enable = true;
}
