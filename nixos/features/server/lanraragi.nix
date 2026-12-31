{
  config,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "manga";
      port = config.smrq-net.ports.lanraragi;
    }
  ];

  services.lanraragi = {
    enable = true;
    port = config.smrq-net.ports.lanraragi;
    passwordFile = config.sops.secrets."lanraragi/admin_password".path;
    redis.port = config.smrq-net.ports.lanraragi-redis;
    redis.passwordFile = config.sops.secrets."lanraragi/redis_password".path;
  };

  users.groups.lanraragi-secrets = { };
  systemd.services.lanraragi.serviceConfig = {
    SupplementaryGroups = [ "lanraragi-secrets" "manatree" ];
    ReadWritePaths = [
      "/mnt/faerie"
    ];
  };
  systemd.services.redis-lanraragi.serviceConfig.SupplementaryGroups = [ "lanraragi-secrets" ];

  sops = {
    secrets = {
      "lanraragi/admin_password" = {
        group = "lanraragi-secrets";
        mode = "0440";
      };
      "lanraragi/redis_password" = {
        group = "lanraragi-secrets";
        mode = "0440";
      };
    };
  };
}
