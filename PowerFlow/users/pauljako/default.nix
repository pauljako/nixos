{pkgs, ...}: {
  imports = [
    ./development.nix
    ./shell.nix
    ./theming.nix
  ];
  /*
  The home.stateVersion option does not have a default and must be set
  */
  home.stateVersion = "25.05";
  /*
  Here goes the rest of your home-manager config, e.g. home.packages = [ pkgs.foo ];
  */

  home.packages = with pkgs; [
    element-desktop
    j4-dmenu-desktop
    nemo
    localsend
    playerctl
    imv
    libinput-gestures
    brightnessctl
    pamixer
    pavucontrol
    distrobox
    python312Packages.pyyaml
    prismlauncher
    openscad
    (pkgs.spotify-player.override {withAudioBackend = "pulseaudio";})
  ];

  services.gnome-keyring.enable = true;
}
