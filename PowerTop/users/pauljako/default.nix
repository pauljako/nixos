{ pkgs, inputs, ... }:
{
  imports = [
    ./development.nix
    ./shell.nix
    ./theming.nix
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
    prismlauncher
    openscad
    jetbrains-toolbox
    btop
    unzip
    supersonic
    helix
    pinentry-gnome3
    fluffychat
    inputs.zen-browser.packages."${stdenv.hostPlatform.system}".default
    (pkgs.spotify-player.override { withAudioBackend = "pulseaudio"; })
  ];

  services.gnome-keyring.enable = true;
}
