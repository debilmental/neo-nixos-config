{ config, pkgs, ... }:

let
  # Package keremimo/noctalia.nvim directly from GitHub
  noctalia-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "noctalia.nvim";
    version = "2026-05-26";
    src = pkgs.fetchFromGitHub {
      owner = "keremimo";
      repo = "noctalia.nvim";
      rev = "main";
      hash = "sha256-dUopp8dhtiwP+azDS5o9ISY+AcmTl3a6/YWSBkiF/Gs="; # Nix will print the real hash on first build
    };
  };

  # Package X3eRo0/dired.nvim directly from GitHub (not in nixpkgs)
  dired-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "dired.nvim";
    version = "2026-05-26";
    src = pkgs.fetchFromGitHub {
      owner = "X3eRo0";
      repo = "dired.nvim";
      rev = "main";
      hash = "sha256-cPbfSoVxKlsUaiHMJ74FROL+9KnZRE4Ed+n823gc/04="; # Nix will print the real hash on first build
    };
    dependencies = [ pkgs.vimPlugins.nui-nvim ];
  };
in
{
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      noctalia-nvim
      transparent-nvim     # Transparent background
      dired-nvim           # Primary Emacs-style Dired file manager
      nui-nvim             # Required dependency for dired-nvim
      nvim-web-devicons    # File/folder icons for dired.nvim & oil.nvim
      oil-nvim             # Secondary buffer-editing file manager (:Oil or <leader>fo)
      vim-visual-multi     # Multiple cursors (just like vis)
      nvim-autopairs       # Auto-close brackets/quotes (vis-autoclose)
      nvim-colorizer-lua   # Hex color previews (vis-colorizer)
    ];

    initLua = ''
      -- Leader key (Space, matching your " fm" mapping in vis)
      vim.g.mapleader = " "
      vim.g.maplocalleader = " "

      -- Editor options matching your visrc.lua + relative line numbers
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.softtabstop = 2
      vim.opt.expandtab = true
      vim.opt.autoindent = true
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.termguicolors = true
      vim.opt.clipboard = "unnamedplus"

      -- Emacs-style space dots (showspaces = true, showtabs = false)
      vim.opt.list = true
      vim.opt.listchars = {
        space = "·",
        tab = "  ",
        trail = "·",
      }

      -- Noctalia colorscheme + transparency
      local ok_noctalia, noctalia = pcall(require, "noctalia")
      if ok_noctalia then
        noctalia.setup({
          palette_path = vim.fn.expand("~/.config/noctalia/colors.json"),
          auto_reload = true,
          transparent = true,
        })
        vim.cmd.colorscheme("noctalia")
      end

      require("transparent").setup({
        extra_groups = { "NormalFloat", "DiredNormal", "FloatBorder" },
      })

      -- Auto-close pairs & 6-digit hex colorizer
      require("nvim-autopairs").setup({})
      require("colorizer").setup({
        "*",
      }, {
        RGB = false,
        RRGGBB = true,
        names = false,
      })

      -- Primary file manager: dired.nvim (with icons enabled)
      require("dired").setup({
        path_separator = "/",
        show_hidden = true,
        show_icons = true,
        show_banner = false,
        hide_details = false,
        override_cwd = true,
        keybinds = {
          dired_enter = "<CR>",
          dired_back = "-",
          dired_up = "_",
          dired_rename = "R",
          dired_delete = "D",
          dired_mark = "m",
          dired_copy = "C",
          dired_paste = "P",
          dired_quit = "q",
        },
      })

      -- Secondary file manager: oil.nvim (available via <leader>fo or :Oil)
      require("oil").setup({
        default_file_explorer = false,
        view_options = {
          show_hidden = true,
        },
      })

      -- File manager keybinds: dired.nvim on "-" and "<Space>fm", oil.nvim on "<Space>fo"
      vim.keymap.set("n", "-", "<CMD>Dired<CR>", { desc = "Open parent folder in Dired" })
      vim.keymap.set("n", "<leader>fm", "<CMD>Dired<CR>", { desc = "Open current folder in Dired" })
      vim.keymap.set("n", "<leader>fo", "<CMD>Oil<CR>", { desc = "Open folder in Oil (editable buffer)" })
    '';
  };

  # Preserve your user theme, plugins, and initLua when running sudo nvim
  home.shellAliases = {
    sudo = "sudo "; # Allows aliases to expand after sudo
    snvim = "sudo -E nvim";
  };
  home.sessionVariables = {
    SUDO_EDITOR = "nvim";
  };
}
