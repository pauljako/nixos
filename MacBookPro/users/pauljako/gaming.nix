{
  osConfig,
  pkgs,
  lib,
  ...
}: {
  home.packages = with pkgs;
    lib.mkIf osConfig.customization.gaming [
      prismlauncher
      mindustry-wayland
      superTuxKart
    ];
}
