{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    fluxcd
    kubeseal
    kubernetes-helm
    nfs-utils
  ];

  # Enable virt-manager
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  # Docker
  virtualisation.docker.enable = true;

  # Waydroid
  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };
}
