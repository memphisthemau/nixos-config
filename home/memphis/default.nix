{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    # ./ghostty.nix
    ./kubernetes.nix
    ./terminals.nix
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

    starship = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        add_newline = true;
        character = {
          success_symbol = "[>](bold green)";
          error_symbol = "[>](bold red)";
          vimcmd_symbol = "[<](bold green)";
        };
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

    # wezterm = {
    #   enable = true;
    #   enableZshIntegration = true;

    #   settings = {
    #     color_scheme = "Catppuccin Frappe";
    #     font_size = 10.5;
    #     font = lib.generators.mkLuaInline ''
    #       wezterm.font("CaskaydiaCove Nerd Font Mono")
    #       h
    #     '';
    #     # HarfBuzz text shaper.
    #     font_shaper = "Harfbuzz";
    #     harfbuzz_features = [
    #       "calt=1"
    #       "clig=1"
    #       "liga=1"
    #     ];
    #   };
    # };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        ls = "eza";
        ll = "ls --long --header --git";
        lr = "ls --long --header --git --sort accessed";
        lt = "ls --long --header --tree --sort accessed";
      };

      history = {
        size = 10000;
        save = 10000;
      };

      defaultKeymap = "viins";
    };
  };
}
