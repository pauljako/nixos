{lib, ...}: {
  networking.useDHCP = lib.mkDefault true;

  networking.hostName = "MacBookPro"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Enable the OpenSSH deamon
  services.openssh.enable = true;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [
    53317 #LocalSend
    6443
    2049
    2379
    2380
    5900
  ];
  networking.firewall.allowedUDPPorts = [
    53317 #LocalSend
    8472
    5900
  ];
  # Or disable the firewall altogether.
  networking.firewall.enable = true;

  networking.hosts = {
    "100.64.0.47" = ["pauljako.me" "homeassistant.pauljako.me" "immich.pauljako.me" "git.pauljako.me" "blog.pauljako.me"];
  };

  # Steam Ports
  programs.steam.localNetworkGameTransfers.openFirewall = true;
  programs.steam.remotePlay.openFirewall = true;

  # Enable Tailscale
  services.tailscale.enable = true;
}
