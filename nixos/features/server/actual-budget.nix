{
  config,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "budget";
      port = config.smrq-net.ports.actual;
    }
  ];

  virtualisation.oci-containers.containers.actual = {
    image = "ghcr.io/actualbudget/actual:latest";
    autoStart = true;
    ports = [ "${toString config.smrq-net.ports.actual}:5006" ];
    volumes = [
      "/var/lib/actual:/data"
    ];
  };
}
