{pkgs, lib, ...}: {
  programs.neovim = {
    enable = true;
    sideloadInitLua = true;
    plugins = with pkgs.vimPlugins; [
      onedark-nvim
      lualine-nvim
    ];
  };
  
  xdg.configFile = {
    "nvim/init.lua".source = ./init.lua;
  };
}
