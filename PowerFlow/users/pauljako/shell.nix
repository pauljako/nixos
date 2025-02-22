{pkgs, ...}: {
  home.packages = with pkgs; [
    zoxide
    thefuck
    fzf
    zellij
  ];

  programs.zsh = {
    enable = true;
    initExtra = "source /home/pauljako/.config/dotfiles/main";
    #profileExtra = "[ \"$(tty)\" = \"/dev/tty1\" ] && exec sway";
  };

  home.shellAliases = {
    rebuild = "doas nixos-rebuild switch --impure --upgrade --flake ~/NixOS && doas nix-store --gc";
  };
}
