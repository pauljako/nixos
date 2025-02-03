{
  boot.initrd.availableKernelModules = ["xhci_pci" "usbhid" "usb_storage"];
  boot.initrd.kernelModules = [];
  boot.kernelModules = [];
  boot.extraModulePackages = [];

  # Bootloader.
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      theme = /grub-theme;
    };
    efi.canTouchEfiVariables = false;
  };
  boot.plymouth.enable = true;
}
