{ ... }:

{
  programs = {
    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        side-by-side = true;
        line-numbers = true;
      };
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
  };
}
