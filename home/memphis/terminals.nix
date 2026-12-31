{ lib, ... }:

{
  programs = {
    wezterm = {
      enable = true;
      enableZshIntegration = true;

      settings = {
        color_scheme = "Catppuccin Frappe";
        font_size = 10.5;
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

    ghostty = {
      enable = true;
      systemd.enable = true;
      enableZshIntegration = true;

      settings = {
        theme = "Catppuccin Frappe";

        font-family = "CaskaydiaCove Nerd Font Mono";
        font-size = 10.5;

        # Enable ligatures.
        font-feature = [
          "calt"
          "clig"
          "liga"
        ];

        window-show-tab-bar = "always";
        gtk-titlebar-style = "tabs";
        gtk-tabs-location = "top";
      };
    };
  };

  # Used by CLI applications that respect the TERMINAL variable.
  home.sessionVariables.TERMINAL = "ghostty";
}
