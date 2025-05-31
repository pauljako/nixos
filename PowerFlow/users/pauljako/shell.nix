{pkgs, ...}: {
  home.packages = with pkgs; [
    zoxide
    thefuck
    fzf
    zellij
    eza
  ];

  programs.zsh = {
    enable = true;
    initExtra = "source /home/pauljako/.config/dotfiles/main";
    #profileExtra = "[ \"$(tty)\" = \"/dev/tty1\" ] && exec sway";
  };

  home.shellAliases = {
    rebuild = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas result/bin/switch-to-configuration switch && unlink result";
    rebuild-boot = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas result/bin/switch-to-configuration boot && unlink result";
    rebuild-test = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas result/bin/switch-to-configuration test && unlink result";
  };
}
