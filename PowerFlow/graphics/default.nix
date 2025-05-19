{pkgs, ...}: {
  imports = [
    # Enable the login manager (regreet)
    ./regreet.nix
    # GTK Settings
    ./gtk.nix
    # The Sunshine Streaming Server
    ./streaming.nix
  ];

  environment.systemPackages = with pkgs; [
    grim
    wl-clipboard
    mako
    tofi
    yambar
  ];

  fonts.fontDir.enable = true;

  # Sway
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    package = pkgs.swayfx;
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
        prettyName = "SwayFX";
        comment = "SwayFX compositor managed by UWSM";
        binPath = "${pkgs.swayfx}/bin/sway";
      };
    };
  };

  nixpkgs.overlays = [
    (import ./virglrenderer-overlay.nix)
    (import ./widevine-overlay.nix)
  ];
}
