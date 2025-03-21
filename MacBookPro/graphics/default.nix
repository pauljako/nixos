{pkgs, ...}: {
  imports = [
    ./regreet.nix
    ./gtk.nix
    ./qtile.nix
    ./gnome.nix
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
    enable = true;
    wrapperFeatures.gtk = true;
    package = pkgs.swayfx;
  };

  # Universal Wayland Session Manager
  programs.uwsm = {
    enable = true;
    waylandCompositors = {
      swayfx = {
        prettyName = "SwayFX";
        comment = "SwayFX compositor managed by UWSM";
        binPath = "${pkgs.swayfx}/bin/sway";
      };
    };
  };
}
