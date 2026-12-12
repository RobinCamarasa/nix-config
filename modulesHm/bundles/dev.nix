{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [
    ../features/yazi.nix
    ../features/fzf.nix
    ../features/starship.nix
    ../features/direnv.nix
    ../features/nvim/nvim.nix
    ../features/tmux/tmux.nix
    ../features/git/git.nix
    ../features/bash.nix
    ../features/zoxide.nix
    ../features/neomutt.nix
    ../features/crush/crush.nix

    # homebrewed
    ../homebrewed-features/kubectl.nix
  ];
  options = {
    bd.dev.enable = lib.mkEnableOption "enables dev";
  };
  config = {
    ft.yazi.enable = lib.mkDefault config.bd.dev.enable;
    ft.fzf.enable = lib.mkDefault config.bd.dev.enable;
    ft.starship.enable = lib.mkDefault config.bd.dev.enable;
    ft.direnv.enable = lib.mkDefault config.bd.dev.enable;
    ft.nvim.enable = lib.mkDefault config.bd.dev.enable;
    ft.tmux.enable = lib.mkDefault config.bd.dev.enable;
    ft.tmux.main = lib.mkDefault false;
    ft.git.enable = lib.mkDefault config.bd.dev.enable;
    ft.bash.enable = lib.mkDefault config.bd.dev.enable;
    ft.zoxide.enable = lib.mkDefault config.bd.dev.enable;
    ft.crush.enable = lib.mkDefault config.bd.dev.enable;

    # homebrewed
    ft.kubectl.enable = lib.mkDefault config.bd.dev.enable;

    ft.neomutt.enable = lib.mkDefault false;
  };
}
