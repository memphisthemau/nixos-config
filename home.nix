{ config, pkgs, lib, ... }:

{
  home.stateVersion = "26.11";
  # home.username = "memphis";
  # home.homeDirectory = "/home/memphis";
  home.packages = with pkgs; [
    curl
    git
    jq
    tree

    # Standard fonts.
    cascadia-code

    neovim
    # Nerd fonts.
    nerd-fonts.caskaydia-cove
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono

    ripgrep
    vim
    yq
  ];

  fonts.fontconfig.enable = true;

  xdg.enable = true;

  programs.home-manager.enable = true;

  programs = {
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

    wezterm = {
      enable = true;
      enableZshIntegration = true;

      settings = {
        color_scheme = "Catppuccin Frappe";
	font_size = 11;
        font = lib.generators.mkLuaInline ''
          wezterm.font("CaskaydiaCove Nerd Font Mono")
        '';
	# HarfBuzz text shaper.
	font_shaper = "Harfbuzz";
        harfbuzz_features = [
          "calt=1"
          "clig=1"
          "liga=1"
        ];
      };
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      shellAliases = {};
      history = {
        size = 10000;
        save = 10000;
      };
      defaultKeymap = "viins";
    };
  };
}
