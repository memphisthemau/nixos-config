{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./editor.nix
    ./git.nix
    ./kubernetes.nix
    ./terminals.nix
    ./shell.nix
  ];

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    curl
    eza
    jq
    cascadia-code
    markdownlint-cli2
    nerd-fonts.caskaydia-cove
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    python315
    ripgrep
    ruff
    tree
    yq-go
  ];

  fonts.fontconfig.enable = true;

  xdg.enable = true;

  programs.home-manager.enable = true;

  programs = {
    calibre = {
      enable = true;
    };

    firefox = {
      enable = true;
    };

    uv = {
      enable = true;
      settings = {
        python-downloads = "never";
        python-preference = "only-system";
      };
    };
  };
}
