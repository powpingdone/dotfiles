{pkgs, lib, ...}: {
  programs.neovim = {
    enable = true;
    initLua = builtins.readFile ./init.lua;
    plugins = with pkgs.vimPlugins; [
      onedark-nvim
      lualine-nvim
      direnv-nvim
      nvim-lspconfig
    ];
  };
}
