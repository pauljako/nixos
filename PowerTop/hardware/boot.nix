{
  pkgs,
  lib,
  ...
}:
{
  boot = {
    initrd.availableKernelModules = [
      "nvme"
      "xhci_pci"
      "usb_storage"
      "sd_mod"
      "sdhci_pci"
    ];
    initrd.kernelModules = [ ];
    initrd.systemd.enable = true;
    kernelModules = [ "kvm-amd" ];
    extraModulePackages = [ ];

    resumeDevice = "/dev/disk/by-uuid/a37033d1-120b-44f0-9bb9-e52a0ae6df06";

    # Clean /tmp on boot
    tmp.cleanOnBoot = true;

    # Bootloader.
    loader = {
      systemd-boot = {
        enable = lib.mkForce false;
        configurationLimit = 5;
        extraEntries = {
          "limine.conf" = ''
            title Limine
            efi /EFI/limine/BOOTX64.efi
          '';
        };
      };
      efi.canTouchEfiVariables = true;
    };

    # Secure Boot
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };

    plymouth = {
      enable = true;
      theme = "connect";
      themePackages = with pkgs; [
        # By default we would install all themes
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "connect" ];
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
      "resume_offset=3461120"
    ];
  };
}
