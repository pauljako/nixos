{pkgs, ...}: {
  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = [pkgs.brlaser];
  };

  # Gnome Keyring
  services.gnome.gnome-keyring.enable = true;

  # Enable Flatpak
  services.flatpak.enable = true;

  # Enable Cron
  services.cron.enable = true;

  # Enable usbmuxd
  services.usbmuxd.enable = true;

  # User-Mounting
  services.udisks2.enable = true;

  systemd.user.services.udiskie = {
    enable = true;
    after = ["network.target"];
    wantedBy = ["default.target"];
    description = "Start udiskie";
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.udiskie}/bin/udiskie";
    };
    unitConfig.ConditionGroup = "users";
  };

  # My laptop does not like suspend
  systemd.services = {
    unload-wifi-sleep = {
      description = "Unloads the mt7925e driver before going to sleep";
      before = ["sleep.target"];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.kmod}/bin/rmmod mt7925e";
      };
      wantedBy = ["sleep.target"];
    };
    load-wifi-sleep = {
      description = "Loads the mt7925e driver after going to sleep";
      after = [
        "suspend.target"
        "hibernate.target"
      ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.kmod}/bin/modprobe mt7925e";
      };
      wantedBy = [
        "suspend.target"
        "hibernate.target"
      ];
    };
  };

  services.logind.settings.Login = {
    HandleLidSwitch = "hibernate";
    HandlePowerKey = "ignore";
    HandlePowerKeyLongPress = "poweroff";
  };

  services.power-profiles-daemon.enable = true;

  # Shiny new Mouse
  hardware.logitech.wireless = {
    enable = true;
    enableGraphical = true;
  };

  programs.adb.enable = true;

  services.syncthing = {
    enable = true;
    user = "pauljako";
    dataDir = "/home/pauljako";
  };

  services.go2rtc.enable = false;
  services.go2rtc.settings.streams.bambu = "rtsp://bblp:26121395@192.168.0.247:322/streaming/live/1";
}
