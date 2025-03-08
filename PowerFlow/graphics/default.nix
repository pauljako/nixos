{pkgs, ...}: {
  imports = [
    # Enable the login manager (regreet)
    ./regreet.nix
    # GTK Settings
    ./gtk.nix
  ];

  environment.systemPackages = with pkgs; [
    grim
    wl-clipboard
    mako
  ];

  fonts.fontDir.enable = true;

  # Sway
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  services.xserver.windowManager.qtile = {
    enable = true;
    extraPackages = python3Packages:
      with python3Packages; [
        qtile-extras
        qtile-bonsai
      ];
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

  nixpkgs.overlays = [
    (import ./virglrenderer-overlay.nix)
  ];
}
