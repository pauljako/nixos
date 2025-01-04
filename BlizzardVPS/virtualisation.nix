{
  # Enable Docker
  virtualisation.docker.enable = true;

  # Kubernetes
  services.k3s = {
    enable = false;
    serverAddr = "https://100.64.0.45:6443";
    token = "jctl6pjvQA34A3N4xrbiKKLomXrLysB";
    role = "agent";
     	extraFlags = toString [
    	# "--debug" # Optionally add additional args to k3s
    	#"--disable=traefik"
      ];
    #clusterInit = true;
  };
}
