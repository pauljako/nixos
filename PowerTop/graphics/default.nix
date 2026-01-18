{pkgs, ...}: {
  imports = [
    # Enable the login manager (regreet or tuigreet)
    # ./regreet.nix
    ./tuigreet.nix
    # The Sunshine Streaming Server
    ./streaming.nix
  ];

  environment.systemPackages = with pkgs; [
    grim
    wl-clipboard
    mako
    tofi
    waybar
    sway-contrib.grimshot
    wdisplays
  ];

  fonts.fontDir.enable = true;

  # Sway
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    package = pkgs.swayfx;
    extraSessionCommands = ''
      export QT_QPA_PLATFORMTHEME=gtk3
    '';
  };

  programs.wayland.miracle-wm.enable = true;

  # Universal Wayland Session Manager
  programs.uwsm = {
    enable = false;
    waylandCompositors = {
      sway = {
        prettyName = "SwayFX";
        comment = "SwayFX compositor managed by UWSM";
        binPath = "${pkgs.swayfx}/bin/sway";
      };
    };
  };
}
