{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
let
  hlp = import ./../../../utils/helpers.nix { inherit inputs; };
  d2Grammar = pkgs.tree-sitter.buildGrammar {
    language = "d2";
    version = inputs.tree-sitter-d2.shortRev;
    src = inputs.tree-sitter-d2;
  };
in
{
  options = {
    ft.nvim.enable = lib.mkEnableOption "enables neovim";
  };
  config = lib.mkIf config.ft.nvim.enable {
    home.packages = [ (pkgs.writeShellScriptBin "vimclip" (builtins.readFile ./sh/vimclip.sh)) ];

    programs.bash.shellAliases = lib.mkIf (config.ft.bash.enable) (
      lib.mkAfter {
        org = "nvim -c OrgOpenFolder";
      }
    );

    programs.neovim = {
      package = pkgs.neovim-unwrapped;
      enable = true;
      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;
      withPython3 = true;
      withRuby = true;
      extraPackages = with pkgs; [
        tree-sitter

        # dhall
        dhall-lsp-server

        # Nix
        nixfmt
        nixd

        # # Lua
        luajitPackages.lua-lsp

        # Bash
        bash-language-server

        # YAML / JSON
        yaml-language-server
        vscode-langservers-extracted

        # Rust
        rust-analyzer
        rustfmt
        lldb_18

        # C / C++
        clang-tools

        # go
        gopls
        delve

        # Python
        basedpyright
        stylua
        isort
        black

        # Haskell
        ormolu
        haskell-language-server

        # typescript
        typescript
        typescript-language-server

        # vue
        vue-language-server

        # helm
        helm-ls

        # typst
        tinymist

        # other
        xclip
        wl-clipboard
        ripgrep
        fd
      ];
      initLua = ''
        ${builtins.readFile ./vim-basic.lua}
      '';
      plugins = with pkgs.vimPlugins; [
        {
          plugin = lazydev-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/lazydev.lua;
        }
        luasnip
        {
          plugin = friendly-snippets;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/nvim-friendly-snippet.lua;
        }
        {
          plugin = which-key-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/which-key.lua;
        }

        cmp_luasnip
        {
          plugin = nvim-cmp;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/nvim-cmp.lua;
        }
        vim-dadbod
        vim-dadbod-ui
        {
          plugin = harpoon2;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/nvim-harpoon.lua;
        }
        neodev-nvim # LSP essential
        cmp-nvim-lsp # LSP essential
        {
          plugin = nvim-lspconfig;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/lsp.lua;
        }

        nvim-nio
        nvim-dap-ui
        nvim-dap-virtual-text
        nvim-dap-go
        nvim-dap-python
        {
          plugin = nvim-dap;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/nvim-dap.lua;
        }
        {
          plugin = conform-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/conform.lua;
        }

        {
          plugin = tokyonight-nvim;
          type = "viml";
          config = "colorscheme tokyonight-night";
        }
        nvim-web-devicons
        nerdy-nvim
        telescope-ui-select-nvim
        {
          plugin = telescope-fzf-native-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/telescope.lua;
        }
        {
          plugin = telescope-symbols-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/telescope-symbols.lua;
        }
        vim-sleuth
        {
          plugin = mini-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/mini-nvim.lua;
        }
        {
          plugin = oil-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/nvim-oil.lua;
        }
        {
          plugin = gitsigns-nvim;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/gitsigns.lua;
        }
        {
          plugin = vim-fugitive;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/vim-fugitive.lua;
        }

        {
          plugin = (
            nvim-treesitter.withPlugins (p: [
              p.tree-sitter-nix
              p.tree-sitter-vim
              p.tree-sitter-bash
              p.tree-sitter-rust
              p.tree-sitter-lua
              p.tree-sitter-python
              p.tree-sitter-json
              p.tree-sitter-yaml
              p.tree-sitter-roc
              p.tree-sitter-dhall
              p.tree-sitter-go
              p.tree-sitter-c
              p.tree-sitter-haskell
              p.tree-sitter-typescript
              p.tree-sitter-vue
              p.tree-sitter-helm
              p.tree-sitter-typst
              d2Grammar
            ])
          );
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/nvim-treesitter.lua;
        }

        plenary-nvim
        {
          plugin = undotree;
          type = "viml";
          config = hlp.vim.toLuaFile ./plugins/undotree.lua;
        }

        copilot-vim
        CopilotChat-nvim

        #{
        #  plugin = orgmode;
        #  config = hlp.vim.toLuaFile ./plugins/nvim-orgmode.lua;
        #}
      ];
    };
  };
}
