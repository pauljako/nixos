{
  # Bootloader.
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      theme = /grub-theme;
      efiInstallAsRemovable = true;
      efiSupport = true;
    };
    efi.canTouchEfiVariables = false;
  };
  boot.plymouth.enable = true;
}
