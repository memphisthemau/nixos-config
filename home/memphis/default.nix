{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./kubernetes.nix
    ./terminals.nix
    ./shell.nix
  ];

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    curl
    eza
    jq
    tree
    cascadia-code
    markdownlint-cli2
    nerd-fonts.caskaydia-cove
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    ripgrep
    yq-go
  ];

  fonts.fontconfig.enable = true;

  xdg.enable = true;

  programs.home-manager.enable = true;

  programs = {
    calibre = {
      enable = true;
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        side-by-side = true;
        line-numbers = true;
      };
    };

    firefox = {
      enable = true;
    };

    gh = {
      enable = true;
      settings.git_protocol = "https";
    };

    git = {
      enable = true;
      settings = {
        user = {
          name = "Memphis";
          email = "38934943+memphisthemau@users.noreply.github.com";
          useConfigOnly = true;
        };
        init.defaultBranch = "main";
      };
    };

    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      initLua = ''
                vim.opt.textwidth = 79
        	vim.opt.colorcolumn = "+1"
      '';
    };
  };
}
