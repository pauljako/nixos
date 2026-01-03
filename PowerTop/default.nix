{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    ./hardware
    ./graphics
    ./users
    ./localization.nix
    ./services.nix
    ./security.nix
    ./virtualisation.nix
  ];

  environment.systemPackages = with pkgs; [
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    git
    htop
    killall
    screen
    zlib
    waypipe
    jq

    inputs.rodeonix.packages."${stdenv.hostPlatform.system}".default

    # Programming Languages and other stuff
    python314
    dbus.lib
    gnumake42
    gcc14
    pkg-config
    rustup
    nodejs_22
    temurin-bin
  ];

  # Enable ZSH
  programs.zsh.enable = true;

  # Enable Steam
  programs.steam.enable = true;

  # Allow unfree packages
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "olm-3.2.16"
    ];
  };

  # Enable Comma
  programs.nix-index-database.comma.enable = true;

  # Enable Flake Support
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.package = pkgs.lixPackageSets.stable.lix;

  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        system = prev.stdenv.hostPlatform.system;
      };
    })
    (final: prev: {
      stable = import inputs.nixpkgs {
        system = prev.stdenv.hostPlatform.system;
      };
    })
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
