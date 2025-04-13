{pkgs, ...}: {
  imports = [
    ./shell.nix
    ./theming.nix
    ./development.nix
    ./gaming.nix
  ];
  /*
  The home.stateVersion option does not have a default and must be set
  */
  home.stateVersion = "24.05";
  /*
  Here goes the rest of your home-manager config, e.g. home.packages = [ pkgs.foo ];
  */

  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    element-desktop
    j4-dmenu-desktop
    spotify
    nemo
    localsend
    playerctl
    discord
    imv
    libinput-gestures
    brightnessctl
    pamixer
    pavucontrol
    via
    distrobox
    python312Packages.pyyaml
    (builtins.getFlake "github:youwen5/zen-browser-flake").packages.${pkgs.system}.zen-browser
    (pkgs.spotify-player.override {withAudioBackend = "pulseaudio";})
    openscad
    yazi
    dust
  ];

  services.kdeconnect = {
    indicator = true;
    enable = true;
  };

  services.gnome-keyring.enable = true;
}
