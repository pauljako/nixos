{ config, pkgs, ... }:
let
  home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/release-24.11.tar.gz";
in
{
  imports = [
    (import "${home-manager}/nixos")
  ];

  home-manager.users.pauljako = {
    /* The home.stateVersion option does not have a default and must be set */
    home.stateVersion = "24.05";
    /* Here goes the rest of your home-manager config, e.g. home.packages = [ pkgs.foo ]; */

    home.packages = [
    	pkgs.zoxide
	pkgs.thefuck
	pkgs.element-desktop
	pkgs.j4-dmenu-desktop
	pkgs.gh
	pkgs.spotify
	pkgs.nemo
	pkgs.localsend
	pkgs.playerctl
	pkgs.discord
	pkgs.imv
	pkgs.libinput-gestures
	pkgs.brightnessctl
	pkgs.pamixer
	pkgs.pavucontrol
	pkgs.jetbrains.pycharm-community-bin
	pkgs.jetbrains.idea-community-bin
	pkgs.via
	pkgs.vscode
	pkgs.fzf
	pkgs.distrobox
	pkgs.python312Packages.pyyaml
	pkgs.zed-editor
	#pkgs.python311Packages.tkinter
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
	profileExtra = "[ \"$(tty)\" = \"/dev/tty1\" ] && exec sway";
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
    	gtk-application-prefer-dark-theme=1;
    };

    qt.enable = true;

    qt.style.name = "kvantum";

    programs.foot.enable = true;

    services.gnome-keyring.enable = true;
  };
}
