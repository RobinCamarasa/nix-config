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
    ];
    xdg.configFile."crush/crushrc" = {
      executable = true;
      text = ''
        #!/usr/bin/env bash
        # Managed by home-manager (modulesHm/features/crush/crush.nix).
        # OAuth tokens stay in ~/.local/share/crush/crush.json.

        option skill-path ${./skills}

        model large copilot/claude-haiku-5.5 --max-tokens 100000

        option ui compact true

        lsp add go --command gopls
        lsp add nix --command nixd
      '';
    };
  };
}
