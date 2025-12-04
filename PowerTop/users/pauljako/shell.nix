{
  pkgs,
  lib,
  ...
}: {
  home.packages = with pkgs; [
    zoxide
    fzf
    zellij
    eza
  ];

  programs.zsh = {
    enable = true;
    initContent = lib.mkOrder 1000 "source /home/pauljako/.config/dotfiles/main";
  };

  home.shellAliases = {
    rebuild = "doas ${pkgs.nixos-rebuild-ng}/bin/nixos-rebuild-ng switch --flake ~/NixOS";
    rebuild-boot = "doas ${pkgs.nixos-rebuild-ng}/bin/nixos-rebuild-ng boot --flake ~/NixOS";
    rebuild-test = "doas ${pkgs.nixos-rebuild-ng}/bin/nixos-rebuild-ng test --flake ~/NixOS";
  };
}
