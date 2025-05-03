{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ./hardware
    ./graphics
    ./users
    ./localization.nix
    ./services.nix
    ./virtualisation.nix
    ./security.nix
    ./options.nix
    ./customizations.nix
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    git
    htop
    killall

    dbus.lib
    python3
    python312Full
    zlib
    gnumake42
    gcc14
    pkg-config
    rustup
    nodejs_22
    altserver-linux
  ];

  # Enable Flake Support
  nix.settings.experimental-features = ["nix-command" "flakes"];

  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        system = prev.system;
      };
    })
    (final: prev: {
      stable = import inputs.nixpkgs {
        system = prev.system;
      };
    })
    (final: prev: {
      unstable-fixed = import inputs.nixpkgs-unstable-fixed {
        system = prev.system;
      };
    })
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?
}
