{pkgs, ...}: {
  boot = {
    initrd.availableKernelModules = ["xhci_pci" "usbhid" "usb_storage"];
    initrd.kernelModules = [];
    kernelModules = [];
    extraModulePackages = [];

    # Bootloader.
    loader = {
      grub = {
        enable = true;
        device = "nodev";
        theme = /grub-theme;
      };
      efi.canTouchEfiVariables = false;
    };
    plymouth = {
      enable = true;
      theme = "loader_2";
      themePackages = with pkgs; [
        # By default we would install all themes
        (adi1090x-plymouth-themes.override {
          selected_themes = ["loader_2"];
        })
      ];
    };
    # Enable "Silent boot"
    consoleLogLevel = 3;
    initrd.verbose = false;
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
    ];
  };
}
