{pkgs, ...}: {
  services.xserver.desktopManager.gnome.enable = true;
  environment.gnome.excludePackages = with pkgs; [
    atomix
    hitori # sudoku game
    iagno # go game
    tali # poker game
  ];
}
