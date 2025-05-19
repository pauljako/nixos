{
  pkgs,
  config,
  ...
}: {
  # enable NAT
  networking.nat.enable = true;
  networking.nat.externalInterface = "end0";
  networking.nat.internalInterfaces = ["wg0"];
  networking.firewall = {
    allowedUDPPorts = [51820];
  };

  networking.wireguard.interfaces = {
    # "wg0" is the network interface name. You can name the interface arbitrarily.
    wg0 = {
      # Determines the IP address and subnet of the server's end of the tunnel interface.
      #ips = [ "10.10.10.2/24" ];
      ips = ["10.10.10.5/24"];

      # The port that WireGuard listens to. Must be accessible by the client.
      listenPort = 51820;

      # This allows the wireguard server to route your traffic to the internet and hence be like a VPN
      # For this to work you have to set the dnsserver IP of your router (or dnsserver of choice) in your clients
      # postSetup = ''
      #   ${pkgs.iptables}/bin/iptables -t nat -A POSTROUTING -s 10.10.10.0/24 -o end0 -j MASQUERADE
      # '';

      # This undoes the above command
      # postShutdown = ''
      #  ${pkgs.iptables}/bin/iptables -t nat -D POSTROUTING -s 10.10.10.0/24 -o end0 -j MASQUERADE
      # '';

      # Path to the private key file.
      #
      # Note: The private key can also be included inline via the privateKey option,
      # but this makes the private key world-readable; thus, using privateKeyFile is
      # recommended.
      privateKeyFile = "/home/pauljako/wireguard-keys/private";

      peers = [
        # List of allowed peers.
        {
          # nixos
          publicKey = "AXbV585I8B08jLU5dYeudZ5XcDDe6tRJR/hBnsJWSBI=";
          endpoint = "192.168.1.230:51820";
          allowedIPs = ["10.10.10.1/32"];
        }
        {
          # rpi-backup
          publicKey = "SE3kk57hVQFj5eeygq4dI2tgvGcsJihFIgadhtyaHz0=";
          allowedIPs = ["10.10.10.2/32"];
          endpoint = "192.168.1.229:51820";
        }
        {
          # Might
          publicKey = "JWsAwZZBuiOTzijLdcCeHrHfhX5NhHwlfkY0wqNCt20=";
          allowedIPs = ["10.10.10.4/32"];
          endpoint = "100.64.0.73:51820";
        }
        {
          # Might
          publicKey = "wm5opQwnO9Dq3J3B6ncftYcR5lQserAXajfQ5Pj0gFY=";
          allowedIPs = ["10.10.10.5/32"];
          endpoint = "100.64.0.79:51820";
        }
        {
          # vincenz-laptop-2
          publicKey = "/ooCMIw+gllJXhkED/KmMmW270u2xa8ibflf22kIFh8=";
          allowedIPs = ["10.10.10.8/32"];
          endpoint = "100.100.100.100:51820";
        }
        {
          # vincenz-laptop-1
          publicKey = "/ooCMIw+gllJXhkED/KmMmW270u2xa8ibflf22kIFh8=";
          allowedIPs = ["10.10.10.7/32"];
          endpoint = "100.100.100.100:51820";
        }
        {
          # vincenz-pi
          publicKey = "/ooCMIw+gllJXhkED/KmMmW270u2xa8ibflf22kIFh8=";
          allowedIPs = ["10.10.10.6/32"];
          endpoint = "100.100.100.100:51820";
        }
        {
          # power
          publicKey = "6csBpUvcSI/WUZNw8Nu9370S3PSg7nABqK4RkLOAXTQ=";
          endpoint = "192.168.1.208:51820";
          allowedIPs = ["10.10.10.9/32"];
        }
        {
          # node
          publicKey = "/ooCMIw+gllJXhkED/KmMmW270u2xa8ibflf22kIFh8=";
          allowedIPs = ["10.10.10.3/32"];
          endpoint = "192.168.1.249:51820";
        }
      ];
    };
  };
}
