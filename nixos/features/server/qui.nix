{
  config,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "torrent";
      port = config.smrq-net.ports.qui;
    }
  ];

  systemd.tmpfiles.rules = [
    "d /var/lib/qui 0755 root root -"
  ];

  virtualisation.oci-containers.containers.qui = {
    image = "ghcr.io/autobrr/qui:latest";
    autoStart = true;
    ports = [ "${toString config.smrq-net.ports.qui}:7476" ];
    volumes = [
      "/var/lib/qui:/config"
    ];
  };
}
