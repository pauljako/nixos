{pkgs, ...}: {
  boot = {
    # Bootloader.
    loader = {
      grub = {
        enable = true;
        device = "nodev";
        theme = /grub-theme;
        efiInstallAsRemovable = true;
        efiSupport = true;
      };
      efi.canTouchEfiVariables = false;
    };
    plymouth = {
      enable = false;
      theme = "loader_2";
      themePackages = with pkgs; [
        # By default we would install all themes
        (adi1090x-plymouth-themes.override {
          selected_themes = ["loader_2"];
        })
      ];
    };
    # Enable "Silent boot"
    # consoleLogLevel = 3;
    # initrd.verbose = false;
    resumeDevice = "/dev/disk/by-uuid/aaea5513-a070-4736-a621-294628a1a3ba";
    kernelParams = [
      # "quiet"
      # "splash"
      "boot.shell_on_fail"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
      "resume_offset=4179968"
      "resume=/dev/disk/by-uuid/aaea5513-a070-4736-a621-294628a1a3ba"
    ];
  };
}
