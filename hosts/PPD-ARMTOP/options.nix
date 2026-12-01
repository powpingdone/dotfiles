{...}: {
  ppd = {
    system = "aarch64-linux";
    cores = 4;
    jobs = 3;

    desktop = {
      enable = true;
      gnome = false;
      kde = true;
    };
    box64.enable = false;
    steam.enable = true;
    isHIDPI = true;
    idevice.enable = true;
    bootloader.systemd-boot = true;
    ghidra.enable = false;
    podman.enable = true;
    emacs.enable = true;
  };
}
