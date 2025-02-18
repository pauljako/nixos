{
  # Bootloader.
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      theme = /grub-theme;
    };
    efi.canTouchEfiVariables = true;
  };
  boot.plymouth.enable = true;
}
