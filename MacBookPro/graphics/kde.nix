{
  config,
  pkgs,
  ...
}: {
  services.displayManager.sddm.enable = config.parsedCustomization.windowManager.displayManager == "sddm";
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = config.customization.windowManager == "kde";
  environment.systemPackages = with pkgs;
    lib.mkIf (config.customization.windowManager == "kde") [
      kdePackages.neochat
    ];
}
