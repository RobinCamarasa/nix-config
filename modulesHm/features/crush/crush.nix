{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
let
  crushPkg = pkgs.callPackage "${inputs.charmbracelet-nur}/pkgs/crush" { };
in
{
  options = {
    ft.crush.enable = lib.mkEnableOption "enables crush";
  };

  config = lib.mkIf config.ft.crush.enable {
    home.packages = [
      crushPkg
      pkgs.gopls
      pkgs.nixd
      pkgs.luajitPackages.lua-lsp
      pkgs.bash-language-server
      pkgs.yaml-language-server
      pkgs.vscode-langservers-extracted
      pkgs.basedpyright
      pkgs.rust-analyzer
      pkgs.dhall-lsp-server
      pkgs.haskell-language-server
      pkgs.typescript
      pkgs.typescript-language-server
      pkgs.vue-language-server
      pkgs.clang-tools
      pkgs.helm-ls
      pkgs.tinymist
    ];
    xdg.configFile."crush/CRUSH.md".source = ./CRUSH.md;
    xdg.configFile."crush/crushrc" = {
      executable = true;
      text = ''
        #!/usr/bin/env bash
        # Managed by home-manager (modulesHm/features/crush/crush.nix).
        # OAuth tokens stay in ~/.local/share/crush/crush.json.

        option skill-path ${./skills}
        option global-context-path ${config.xdg.configHome}/crush/CRUSH.md

        model large copilot/claude-haiku-5.5 --max-tokens 100000

        option ui compact true

        lsp add go --command gopls
        lsp add nix --command nixd
        lsp add lua --command lua-lsp --filetypes lua
        lsp add bash --command bash-language-server --args start --filetypes sh --filetypes bash
        lsp add yaml --command yaml-language-server --args --stdio --filetypes yaml
        lsp add json --command vscode-json-language-server --args --stdio --filetypes json --filetypes jsonc
        lsp add python --command basedpyright-langserver --args --stdio --filetypes python
        lsp add rust --command rust-analyzer --filetypes rust
        lsp add dhall --command dhall-lsp-server --filetypes dhall
        lsp add haskell --command haskell-language-server-wrapper --args --lsp --filetypes haskell
        lsp add typescript --command typescript-language-server --args --stdio --filetypes javascript --filetypes typescript --filetypes vue --init-options '{"plugins":[{"name":"@vue/typescript-plugin","location":"${pkgs.vue-language-server}/lib/node_modules/@vue/language-server","languages":["vue"]}]}'
        lsp add vue --command vue-language-server --args --stdio --filetypes vue
        lsp add c --command clangd --filetypes c --filetypes cpp --filetypes objc --filetypes objcpp
        lsp add helm --command helm_ls --args serve --filetypes helm
        lsp add typst --command tinymist --filetypes typst

        hook add PreToolUse --matcher "^bash$" --command "bash ${./hooks/bash-guard.sh}" --name bash-guard
      '';
    };
  };
}
