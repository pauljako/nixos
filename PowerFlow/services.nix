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
}
