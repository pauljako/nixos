{
  pkgs,
  lib,
  config,
  ...
}: {
  imports = [
    ./regreet.nix
    ./kde.nix
    ./gtk.nix
    # ./qtile.nix
  ];

  environment.systemPackages = with pkgs; [
    firefox
    grim
    wl-clipboard
    mako
    tofi
    yambar
  ];

  # Sway
  programs.sway = {
    enable = config.parsedCustomization.windowManager.isSway;
    wrapperFeatures.gtk = true;
    package =
      if (config.customization.windowManager == "swayfx")
      then pkgs.swayfx
      else pkgs.sway;
  };

  # Universal Wayland Session Manager
  programs.uwsm = {
    enable = config.parsedCustomization.windowManager.isBarebones;
    waylandCompositors = {
      swayfx = lib.mkIf (config.customization.windowManager == "swayfx") {
        prettyName = "SwayFX";
        comment = "SwayFX compositor managed by UWSM";
        binPath = "${pkgs.swayfx}/bin/sway";
      };
      sway = lib.mkIf (config.customization.windowManager == "sway") {
        prettyName = "Sway";
        comment = "Sway compositor managed by UWSM";
        binPath = "${pkgs.sway}/bin/sway";
      };
    };
  };

  xdg.portal.enable = lib.mkIf config.customization.windowManager != null;
}
