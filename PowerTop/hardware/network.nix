{
  lib,
  pkgs,
  ...
}: {
  networking.hostName = "PowerTop"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openvpn
    ];
  };

  # Enable the OpenSSH deamon
  services.openssh.enable = true;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [
    53317 #LocalSend
    6443
    2049
    2379
    2380
  ];
  networking.firewall.allowedUDPPorts = [
    53317 #LocalSend
    8472
    67 # DHCP
    68 # DHCP
  ];
  # Or disable the firewall altogether.
  networking.firewall.enable = true;

  # Steam Ports
  programs.steam.localNetworkGameTransfers.openFirewall = true;
  programs.steam.remotePlay.openFirewall = true;

  # Enable Tailscale
  services.tailscale.enable = true;

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.end0.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlan0.useDHCP = lib.mkDefault true;
}
