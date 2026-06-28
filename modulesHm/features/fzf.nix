{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    ft.fzf.enable = lib.mkEnableOption "enables fzf";
  };
  config = lib.mkIf config.ft.fzf.enable {
    programs.fzf = {
      enable = true;
      enableBashIntegration = true;
    };
  };
}
