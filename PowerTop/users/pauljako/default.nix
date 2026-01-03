{
  pkgs,
  inputs,
  config,
  osConfig,
  ...
}:
{
  imports = [
    ./development.nix
    ./shell.nix
    ./theming.nix
    ./gaming.nix
  ];
  # The home.stateVersion option does not have a default and must be set
  home.stateVersion = "25.11";

  home.packages = with pkgs; [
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
    openscad
    btop
    unzip
    supersonic-wayland
    feishin
    helix
    pinentry-gnome3
    fluffychat
    nheko
    signal-desktop
    xfce.mousepad
    orca-slicer
    inputs.zen-browser.packages."${stdenv.hostPlatform.system}".default
    (pkgs.spotify-player.override { withAudioBackend = "pulseaudio"; })
  ];

  services.gnome-keyring.enable = true;

  xdg.userDirs = {
    enable = true;
    extraConfig = {
      XDG_SCREENSHOTS_DIR = "${config.home.homeDirectory}/Pictures/Screenshots";
    };
  };
}
