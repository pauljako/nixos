{config, ...}: {
  services.displayManager.sddm.enable = config.parsedCustomization.windowManager.displayManager == "sddm";
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = config.customization.windowManager == "kde";
}
