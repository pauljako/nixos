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
    hyfetch
    fastfetch
  ];

  programs.zsh = {
    enable = true;
    initContent = lib.mkOrder 1000 "source /home/pauljako/.config/dotfiles/main";
  };

  home.shellAliases = {
    rebuild = "doas ${pkgs.nixos-rebuild-ng}/bin/nixos-rebuild-ng switch --log-format internal-json --flake ~/NixOS |& ${pkgs.nix-output-monitor}/bin/nom --json";
    rebuild-boot = "doas ${pkgs.nixos-rebuild-ng}/bin/nixos-rebuild-ng boot --log-format internal-json --flake ~/NixOS |& ${pkgs.nix-output-monitor}/bin/nom --json";
    rebuild-test = "doas ${pkgs.nixos-rebuild-ng}/bin/nixos-rebuild-ng test --log-format internal-json --flake ~/NixOS |& ${pkgs.nix-output-monitor}/bin/nom --json";
    ns = "${pkgs.nix-search-tv}/bin/nix-search-tv print | ${pkgs.fzf}/bin/fzf --preview '${pkgs.nix-search-tv}/bin/nix-search-tv preview {}' --scheme history";
  };
}
