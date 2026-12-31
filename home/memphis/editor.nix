{ ... }:

{
  programs = {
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
