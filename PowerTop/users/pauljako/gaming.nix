{ pkgs, ... }:
{
  home.packages = with pkgs; [
    prismlauncher
    
    # Enabled System-Wide
    #steam
    
    legcord
  ];

  services.arrpc.enable = true;
}
