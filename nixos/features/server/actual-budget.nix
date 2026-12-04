{
  smrq-net.subdomains = [
    {
      subdomain = "budget";
      port = 5006;
    }
  ];

  virtualisation.oci-containers.containers.actual = {
    image = "ghcr.io/actualbudget/actual:latest";
    autoStart = true;
    ports = [ "5006:5006" ];
    volumes = [
      "/var/lib/actual:/data"
    ];
  };
}
