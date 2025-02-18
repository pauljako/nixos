{pkgs, ...}: {
  home.packages = with pkgs; [
    thefuck
    zoxide
    fzf
  ];

  programs.zsh = {
    enable = true;
    initExtra = "source /home/pauljako/.config/dotfiles/main; export PATH=/home/pauljako/.local/bin:$PATH";
    #profileExtra = "[ \"$(tty)\" = \"/dev/tty1\" ] && exec sway";
  };

  home.shellAliases = {
    rebuild = "doas nixos-rebuild switch --impure --upgrade --flake ~/NixOS && doas nix-store --gc";
  };
}
