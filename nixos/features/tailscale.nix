{
  config,
  ...
}: {
  services.tailscale = {
    enable = true;
    extraUpFlags = [
      "--login-server=https://tailscale.smrq.net"
    ];
  };

  networking.firewall = {
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };
}
