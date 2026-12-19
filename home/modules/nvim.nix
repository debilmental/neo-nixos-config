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

  # CLI tools & Language Servers available only to Neovim
  extraPackages = with pkgs; [
    ripgrep
    fd
    nil # or nixd for Nix LSP
    lua-language-server
    clang-tools
  ];

plugins = with pkgs.vimPlugins; [
  # Theme & UI
  noctalia-nvim
  nvim-web-devicons
  mini-statusline

  # Navigation & Search
  dired-nvim
  oil-nvim
  nui-nvim
  oil-nvim
  plenary-nvim
  telescope-nvim
  which-key-nvim

  # Coding, LSP & Git
  nvim-treesitter.withAllGrammars
  nvim-lspconfig
  blink-cmp
  gitsigns-nvim
  nvim-autopairs
  nvim-colorizer-lua
  vim-visual-multi
  render-markdown-nvim
  orgmode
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

      require('render-markdown').setup()
      require('mini.statusline').setup()
      require('gitsigns').setup()
      require('which-key').setup()
      require("nvim-autopairs").setup({})
      require('blink.cmp').setup({
        keymap = { preset = 'default' }, -- <C-y> accepts; use 'enter' preset if you want <CR> to accept
        completion = {
          accept = {
            auto_brackets = {
              enabled = true,
            },
          },
        },
      })
      require("colorizer").setup({
        "*",
      }, {
        RGB = false,
        RRGGBB = true,
        names = false,
      })

    -- Org-mode setup
    require('orgmode').setup({
      org_agenda_files = '~/hentai/n/**/*',
      org_default_notes_file = '~/hentai/n/refile.org',
    })

      -- File manager: dired.nvim (with icons enabled)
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

      vim.lsp.enable({ 'nil_ls', 'lua_ls', 'clangd' })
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
