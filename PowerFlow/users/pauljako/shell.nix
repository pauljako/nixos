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
    rebuild = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas ~/NixOS/result/bin/switch-to-configuration switch && unlink ~/NixOS/result";
  };
}
