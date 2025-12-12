{ pkgs, ... }:
{
  home.packages = with pkgs; [
    prismlauncher
    steam
    legcord
  ];

  services.arrpc.enable = true;
}
