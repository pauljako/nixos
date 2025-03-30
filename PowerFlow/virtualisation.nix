{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    fluxcd
    kubeseal
    kubernetes-helm
    nfs-utils
  ];

  # Kubernetes
  services.k3s = {
    enable = true;
    serverAddr = "https://100.64.0.96:6443";
    token = "jctl6pjvQA34A3N4xrbiKKLomXrLysB";
    role = "agent";
    package = pkgs.unstable.k3s;
    extraFlags = toString [
      "--disable=traefik"
    ];
  };

  # Enable virt-manager
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  # Docker
  virtualisation.docker.enable = true;
}
