{pkgs, ...}: {
  home.packages = with pkgs; [
    thefuck
    zoxide
    fzf
    eza
  ];

  programs.hyfetch.enable = true;
  programs.fastfetch.enable = true;

  programs.zsh = {
    enable = true;
    initExtra = "source /home/pauljako/.config/dotfiles/main; export PATH=/home/pauljako/.local/bin:$PATH";
    completionInit = "";
    #profileExtra = "[ \"$(tty)\" = \"/dev/tty1\" ] && exec sway";
  };

  home.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
  };

  home.shellAliases = {
    rebuild = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas result/bin/switch-to-configuration switch && unlink result";
    rebuild-boot = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas result/bin/switch-to-configuration boot && unlink result";
    rebuild-test = "nixos-rebuild build --impure --upgrade --flake ~/NixOS && doas result/bin/switch-to-configuration test && unlink result";
  };
}
