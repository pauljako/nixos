{pkgs, ...}: {
  imports = [
    ./development.nix
    ./shell.nix
    ./theming.nix
    ./browser.nix
  ];
  /*
  The home.stateVersion option does not have a default and must be set
  */
  home.stateVersion = "25.05";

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
    firefox
    unzip
    supersonic
    helix
    pinentry-gnome3
    waybar
    sway-contrib.grimshot
    (pkgs.spotify-player.override {withAudioBackend = "pulseaudio";})
    (llama-cpp.override {vulkanSupport = true;})
  ];

  services.gnome-keyring.enable = true;
}
