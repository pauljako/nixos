{
  pkgs,
  config,
  ...
}: {
  # Gnome Keyring
  services.gnome.gnome-keyring.enable = config.parsedCustomization.windowManager.enabled;

  # Enable Flatpak
  services.flatpak.enable = config.parsedCustomization.windowManager.enabled;

  # Enable ZSH
  programs.zsh.enable = true;

  # Enable Steam
  programs.steam.enable = config.customization.gaming;

  # Enable Cron
  services.cron.enable = true;

  # Sound
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
    configPackages = [
      (pkgs.writeTextDir "share/pipewire/pipewire.conf.d/99-pulseaudio-native-tcp.conf" ''
        context.modules = [
          {
            name = libpipewire-module-zeroconf-discover
            args = {}
          }
          {
            name = libpipewire-module-pulse-tunnel
            args = {
              tunnel.mode = sink
            }
          }
        ]
      '')
    ];
  };

  services.udev.packages = [pkgs.via];

  # Enable Avahi
  services.avahi.enable = true;

  # Enable usbmuxd
  services.usbmuxd.enable = true;

  services.atftpd.enable = true;

  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = [pkgs.brlaser];
  };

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

  services.logkeys.enable = true;
  services.logkeys.device = "/dev/input/event4";

  # Shiny new Mouse
  hardware.logitech.wireless = {
    enable = true;
    enableGraphical = config.parsedCustomization.windowManager.enabled;
  };
}
