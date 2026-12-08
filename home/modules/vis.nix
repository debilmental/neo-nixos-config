{
  config,
  pkgs,
  lib,
  ...
}:

let
  visConfigDir = "${config.xdg.configHome}/vis";

  plugins = {
    "vis-modal" = ./../vis/plugins/vis-modal;
    "vis-autoclose" = ./../vis/plugins/vis-autoclose;
    "vis-colorizer" = ./../vis/plugins/vis-colorizer;
    "complete-filename" = ./../vis/plugins/complete-filename;
    "vis-diredit" = ./../vis/plugins/vis-diredit;
  };
in
{
  home.packages = [ pkgs.vis ];

  # daccfiles vis config updated for current vis, plus plugins:
  # modal, autoclose, colorizer, filename completion, cursors and diredit.
  xdg.configFile = {
    "vis/visrc.lua".text = ''
      require('vis')

      -- plugins --
      local autoclose = require('plugins/vis-autoclose')
      local colorizer = require('plugins/vis-colorizer')
      colorizer.three = false
      colorizer.six   = true
      local completefilename = require('plugins/complete-filename')
      local diredit = require('plugins/vis-diredit')
      require('plugins/vis-modal')

      -- global
      vis.events.subscribe(vis.events.INIT, function()
        vis:command("set theme caelus")
      end)

      -- per-window
      vis.events.subscribe(vis.events.WIN_OPEN, function(win)
        vis:command("set tabwidth 2")
        vis:command("set numbers true")
        vis:command("set autoindent true")
        vis:command("set showspaces false")
        vis:command("set showtabs false")
        vis:command("set expandtab on")
        vis:command("set shell /bin/sh")
        vis:map(vis.modes.VISUAL, " y", '"+y"')
        vis:map(vis.modes.NORMAL, " fm", function()
          local path = vis.win.file.path
          if path then
            diredit.open(path:match("^(.*)/[^/]*$") or "/", path:match("[^/]*$"))
          else
            diredit.open(os.getenv("PWD") or ".")
          end
        end, "Open current folder")
      end)

      vis:map(vis.modes.NORMAL, "-", diredit.open_parent, "Open parent folder as a buffer")
    '';

    "vis/themes/caelus.lua".source = ./../vis/themes/caelus.lua;
  }
  // (lib.listToAttrs (
    lib.mapAttrsToList (name: path: {
      name = "vis/plugins/${name}";
      value.source = path;
    }) plugins
  ));
}
