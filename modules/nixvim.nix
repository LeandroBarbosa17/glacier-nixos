{ pkgs, inputs, ... }:

{
  imports = [
    inputs.nixvim.nixosModules.nixvim
  ];

  programs.nixvim = {
    enable = true;

    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals.mapleader = " ";

    extraPackages = with pkgs; [
      git
      ripgrep
      fd
      nixfmt
      stylua
      clang
      clang-tools
      gdb
    ];

    opts = {
      number = true;
      relativenumber = false;

      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      smartindent = true;

      mouse = "a";
      termguicolors = true;

      ignorecase = true;
      smartcase = true;

      wrap = false;
      scrolloff = 8;
      signcolumn = "yes";

      undofile = true;
      clipboard = "unnamedplus";
    };

    colorschemes.catppuccin = {
      enable = true;
      settings = {
        flavour = "mocha";
        transparent_background = true;
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>e";
        action = "<cmd>NvimTreeOpen %:p:h<cr>";
        options.desc = "Alternar árvore de arquivos";
      }
      {
        mode = "n";
        key = "<leader>f";
        action = "<cmd>Telescope find_files<cr>";
        options.desc = "Buscar arquivos";
      }
      {
        mode = "n";
        key = "<leader>g";
        action = "<cmd>Telescope live_grep<cr>";
        options.desc = "Buscar texto";
      }
      {
        mode = "n";
        key = "<leader>F";
        action = "<cmd>lua require('conform').format()<cr>";
        options.desc = "Formatar arquivo";
      }
      {
        mode = "n";
        key = "<leader>r";
        action = "<cmd>CompileRunC<cr>";
        options.desc = "Compilar e executar C";
      }
    ];

    lsp = {
      servers = {
        nixd = {
          enable = true;

          settings.nixd.options.nixos.expr =
            "(builtins.getFlake \"/etc/nixos\").nixosConfigurations.glacier.options";
        };

        lua_ls = {
          enable = true;
        };

        clangd = {
          enable = true;
        };
      };
    };

    plugins = {
      # Aparência
      lualine.enable = true;
      web-devicons.enable = true;

      # Pesquisa
      telescope.enable = true;

      # Fechar automaticamente aspas, chaves, etc
      nvim-autopairs.enable = true;

      # Realce de sintaxe
      treesitter = {
        enable = true;

        highlight.enable = true;
        indent.enable = true;
      };

      # Autocompletar
      cmp = {
        enable = true;

        settings = {
          sources = [
            { name = "nvim_lsp"; }
            { name = "path"; }
            { name = "buffer"; }
          ];

          mapping = {
            "<C-Space>" = "cmp.mapping.complete()";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
          };
        };
      };

      # Formatação
      conform-nvim = {
        enable = true;

        settings = {
          formatters_by_ft = {
            nix = [ "nixfmt" ];
            lua = [ "stylua" ];
            c = [ "clang_format" ];
            cpp = [ "clang_format" ];
          };

          format_on_save = {
            timeout_ms = 500;
            lsp_format = "fallback";
          };
        };
      };

      # Árvore de arquivos
      nvim-tree = {
        enable = true;

        settings = {
          view = {
            width = 30;
          };

          renderer = {
            group_empty = true;
          };

          filters = {
            dotfiles = false;
          };

          git = {
            enable = true;
          };

          actions = {
            open_file = {
              quit_on_open = false;
            };
          };
        };
      };
    };

    extraConfigLua = ''
      vim.api.nvim_create_user_command("CompileRunC", function()
        local source = vim.fn.expand("%:p")
        local output = vim.fn.expand("%:p:r")

        if source == "" or vim.bo.filetype ~= "c" then
          vim.notify("Abra um arquivo C antes de compilar.",
            vim.log.levels.WARN)
          return
        end

        vim.cmd("write")

        local cmd = "clang -g "
          .. vim.fn.shellescape(source)
          .. " -o "
          .. vim.fn.shellescape(output)
          .. " && "
          .. vim.fn.shellescape(output)

        vim.cmd("botright 12split")
        vim.cmd("terminal " .. cmd)
        vim.cmd("startinsert")
      end, {
        desc = "Compilar e executar arquivo C",
      })
    '';

  };
}
