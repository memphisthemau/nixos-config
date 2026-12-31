{ ... }:

{
  programs.ghostty = {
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

  # Used by CLI applications that respect the TERMINAL variable.
  home.sessionVariables.TERMINAL = "ghostty";
}
