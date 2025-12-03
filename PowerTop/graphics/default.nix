{ pkgs, ... }:
{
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
  ];

  fonts.fontDir.enable = true;

  # Sway
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    package = pkgs.swayfx;
  };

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
