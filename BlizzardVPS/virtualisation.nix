{pkgs, ...}: {
  # Enable Docker
  virtualisation.docker.enable = true;

  # Kubernetes
  services.k3s = {
    enable = true;
    serverAddr = "https://100.64.0.96:6443";
    token = "jctl6pjvQA34A3N4xrbiKKLomXrLysB";
    package = pkgs.unstable.k3s;
    role = "server";
    extraFlags = toString [
      # "--debug" # Optionally add additional args to k3s
      #"--disable=traefik"
    ];
    #clusterInit = true;
  };
}
