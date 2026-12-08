{
  config,
  ...
}: {
  services.ddns-updater = {
    enable = true;
    environment = {
      SERVER_ENABLED = "no";
      PERIOD = "5m";
      # LOG_LEVEL = "debug";
      # LOG_CALLER = "short";
    };
  };

  sops = {
    secrets = {
      "cloudflare/zone_identifier" = { };
      "cloudflare/edit_zone_dns_token" = { };
    };
    templates = {
      "ddns-updater-config.json" = {
        content = builtins.toJSON {
          settings = map (entry: {
            provider = "cloudflare";
            zone_identifier = config.sops.placeholder."cloudflare/zone_identifier";
            domain = "${entry.subdomain}.smrq.net";
            ttl = 300;
            token = config.sops.placeholder."cloudflare/edit_zone_dns_token";
            ip_version = "ipv4";
            ipv6_suffix = "";
            proxied = true;
          }) (builtins.filter (entry: entry.public) config.smrq-net.subdomains);
        };
      };
    };
  };

  systemd.services.ddns-updater.serviceConfig = {
    LoadCredential = "config.json:${config.sops.templates."ddns-updater-config.json".path}";
    Environment = [
      "CONFIG_FILEPATH=%d/config.json"
    ];
  };
}
