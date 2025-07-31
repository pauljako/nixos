{pkgs, ...}: {
  # Enable Docker
  virtualisation.docker.enable = true;

  # Kubernetes
  services.k3s = {
    enable = false;
    token = "jctl6pjvQA34A3N4xrbiKKLomXrLysB";
    package = pkgs.unstable.k3s;
    role = "agent";
    serverAddr = "https://100.64.0.96:6443";
    #extraFlags = toString [
    #    "--disable servicelb"
    #    "--disable traefik"
    #    "--disable local-storage"
    #  	"--server https://100.64.0.96:6443"];
  };
}
