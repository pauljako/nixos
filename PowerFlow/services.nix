{
  pkgs,
  inputs,
  ...
}: {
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

  # Shiny new Mouse
  hardware.logitech.wireless = {
    enable = true;
    enableGraphical = true;
  };

  programs.adb.enable = true;

  services.snapserver = {
    enable = true;
    streams = {
      default = {
        type = "tcp";
        location = "127.0.0.1:1786";
        query = {
          mode = "server";
        };
      };
      airplay = {
        type = "airplay";
        location = "${pkgs.shairport-sync}/bin/shairport-sync";
        query = {
          devicename = "AudioHub";
        };
      };
    };
    package = inputs.nixpkgs-2405.legacyPackages.${pkgs.system}.snapcast;
    buffer = 175;
  };

  services.syncthing = {
    enable = true;
    user = "pauljako";
    dataDir = "/home/pauljako";
  };
}
