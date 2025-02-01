# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{
  config,
  pkgs,
  ...
}: let
  apple-silicon-support = builtins.fetchGit "https://github.com/tpwrules/nixos-apple-silicon.git";
in {
  imports = [
    (import "${apple-silicon-support}/apple-silicon-support")
    ./hardware-configuration.nix # Include the results of the hardware scan.
    ./home-manager.nix
    ./gtk.nix
    ./network.nix
  ];

  # Bootloader.
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      theme = /grub-theme;
    };
    efi.canTouchEfiVariables = false;
  };
  boot.plymouth.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "de";
    variant = "mac";
  };

  # Configure console keymap
  console.keyMap = "de";

  fonts.fontDir.enable = true;

  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = [pkgs.brlaser];
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.pauljako = {
    isNormalUser = true;
    description = "Paul Fey";
    extraGroups = ["networkmanager" "wheel" "input" "libvirtd" "docker"];
    packages = with pkgs; [];
    shell = pkgs.zsh;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    git
    grim
    wl-clipboard
    mako
    dbus.lib
    firefox
    python3
    htop
    killall
    fluxcd
    kubeseal
    kubernetes-helm
    python312Full
    nfs-utils
    zlib
    gnumake42
    gcc14
    pkg-config
    rustup
    nodejs_22
    screen
    temurin-bin
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Gnome Keyring
  services.gnome.gnome-keyring.enable = true;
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

  # Enable Flatpak
  services.flatpak.enable = true;

  # Enable ZSH
  programs.zsh.enable = true;

  # Enable Steam
  programs.steam.enable = false;

  # Enable Cron
  services.cron.enable = true;

  # rtkit is optional but recommended
  security.rtkit.enable = true;

  # Sound
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
  };

  services.k3s = {
    enable = false;
    serverAddr = "https://100.64.0.47:6443";
    token = "jctl6pjvQA34A3N4xrbiKKLomXrLysB";
    role = "agent";
    #extraFlags = toString [
    #	"--disable=traefik"
    #];
  };

  # Doas is the new sh*t
  security.sudo.enable = false;
  security.doas = {
    enable = true;
    extraRules = [
      {
        groups = ["wheel"];
        persist = true;
        keepEnv = true;
      }
    ];
  };

  # Enable virt-manager
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  # Enable polkit
  security.polkit.enable = true;

  # Enable usbmuxd
  services.usbmuxd.enable = true;

  # Docker
  virtualisation.docker.enable = true;

  # Display Manager
  programs.regreet = {
    enable = true;
    theme = {
      package = pkgs.mint-themes;
      name = "Mint-Y-Blue";
    };
    iconTheme = {
      package = pkgs.mint-y-icons;
      name = "Mint-Y-Blue";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
    font = {
      package = pkgs.nerd-fonts.jetbrains-mono;
      name = "JetBrainsMonoNerdFont";
    };
  };

  # Enable Bluetooth
  hardware.bluetooth.enable = true;

  # Enable Flake Support
  nix.settings.experimental-features = ["nix-command" "flakes"];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
