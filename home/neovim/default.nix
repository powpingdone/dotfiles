{pkgs, lib, ...}: {
  programs.neovim = {
    enable = true;
    sideloadInitLua = true;
  };
  
  
  xdg.configFile = {
    "nvim/init.lua".source = ./init.lua;
  };
}
