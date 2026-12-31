{
  config,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "audiobookshelf";
      port = config.smrq-net.ports.audiobookshelf;
    }
  ];

  services.audiobookshelf = {
    enable = true;
    port = config.smrq-net.ports.audiobookshelf;
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/abs-agg 0755 root root -"
  ];

  virtualisation.oci-containers.containers.abs-agg = {
    image = "ghcr.io/vito0912/abs-agg:latest";
    ports = [ "${toString config.smrq-net.ports.abs-agg}:3000" ];
    volumes = [
      "/var/lib/abs-agg:/app/data:U"
    ];
    environment = {
      PROVIDER_WHITELIST = "hardcover";
    };
    environmentFiles = [
      config.sops.secrets."audiobookshelf/abs_agg_env".path
    ];
  };

  sops = {
    secrets = {
      "audiobookshelf/abs_agg_env" = { };
    };
  };
}
