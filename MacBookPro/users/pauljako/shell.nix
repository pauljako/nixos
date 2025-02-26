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
    rebuild = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas result/bin/switch-to-configuration switch && unlink result";
  };
}
