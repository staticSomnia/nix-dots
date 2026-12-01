{
  flake.modules.nixos.networking = {
    networking = {
      networkmanager.enable = true;
      networkmanager.dns = "none";
      nameservers = [
        "8.8.8.8"
        "8.8.4.4"
      ];
      firewall = {
        trustedInterfaces = [
          # config.services.tailscale.interfaceName
        ];

        allowedTCPPorts = [
          59100
          59200
          43211
          47200
        ];

        allowedUDPPorts = [
          59100
          59200
          43211
          47200
          # config.services.tailscale.port
        ];
      };
    };
    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
