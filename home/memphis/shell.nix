{ ... }:

{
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
