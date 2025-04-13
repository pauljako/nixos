{pkgs, ...}: {
  home.packages = with pkgs; [
    prismlauncher
    mindustry-wayland
    superTuxKart
  ];
}
