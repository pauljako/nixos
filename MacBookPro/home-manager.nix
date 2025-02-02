{
  config,
  pkgs,
  ...
}: let
  home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/release-24.11.tar.gz";
in {
  imports = [
    (import "${home-manager}/nixos")
  ];

  home-manager.users.pauljako = {
    /*
    The home.stateVersion option does not have a default and must be set
    */
    home.stateVersion = "24.05";
    /*
    Here goes the rest of your home-manager config, e.g. home.packages = [ pkgs.foo ];
    */

    home.packages = with pkgs; [
      zoxide
      thefuck
      element-desktop
      j4-dmenu-desktop
      gh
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
      jetbrains.pycharm-community-bin
      jetbrains.idea-community-bin
      via
      vscode
      fzf
      distrobox
      python312Packages.pyyaml
      zed-editor
      nixd
      (pkgs.spotify-player.override {withAudioBackend = "pulseaudio";})
    ];

    home.pointerCursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      gtk.enable = true;
      size = 24;
    };
    programs.zsh = {
      enable = true;
      initExtra = "source /home/pauljako/.config/dotfiles/main; export PATH=/home/pauljako/.local/bin:$PATH";
      #profileExtra = "[ \"$(tty)\" = \"/dev/tty1\" ] && exec sway";
    };

    home.shellAliases = {
      rebuild = "doas nixos-rebuild switch --impure --upgrade --flake ~/NixOS && doas nix-store --gc";
    };

    gtk.enable = true;

    gtk.theme = {
      package = pkgs.mint-themes;
      name = "Mint-Y-Blue";
    };

    gtk.iconTheme = {
      package = pkgs.mint-y-icons;
      name = "Mint-Y-Blue";
    };

    gtk.gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk.font = {
      package = pkgs.nerdfonts.override {fonts = ["JetBrainsMono"];};
      name = "JetBrainsMonoNerdFont";
    };

    qt.enable = true;

    qt.style.name = "kvantum";

    programs.alacritty = {
      enable = true;
      settings = {
        font = {
          normal = {
            family = "JetBrainsMonoNerdFont";
          };
        };
      };
    };

    services.mako = {
      enable = true;
      defaultTimeout = 5000;
      font = "JetBrainsMonoNerdFont";
    };

    services.gnome-keyring.enable = true;
  };
}
