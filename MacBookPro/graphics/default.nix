{pkgs, ...}: {
  imports = [
    ./regreet.nix
    ./gtk.nix
    ./qtile.nix
  ];

  environment.systemPackages = with pkgs; [
    firefox
    grim
    wl-clipboard
    mako
  ];

  # Sway
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  # Universal Wayland Session Manager
  programs.uwsm = {
    enable = true;
    waylandCompositors = {
      sway = {
        prettyName = "Sway";
        comment = "Sway compositor managed by UWSM";
        binPath = "${pkgs.sway}/bin/sway";
      };
    };
  };
}
