{
  pkgs,
  lib,
  config,
  ...
}:
{
  smrq-net.subdomains = [
    {
      subdomain = "yamtrack";
      port = config.smrq-net.ports.yamtrack;
    }
  ];

  systemd.tmpfiles.rules = [
    "d /var/lib/yamtrack/db 0755 root root -"
  ];

  virtualisation.oci-containers.containers."yamtrack" = {
    image = "ghcr.io/fuzzygrim/yamtrack";
    autoStart = true;
    environment = {
      "ADMIN_ENABLED" = "True";
      "IGDB_NSFW" = "True";
      "MAL_NSFW" = "True";
      "MU_NSFW" = "True";
      "REDIS_URL" = "redis://redis:6379";
      "REGISTRATION" = "False";
      "TMDB_NSFW" = "True";
      "TRACK_TIME" = "False";
      "TZ" = config.time.timeZone;
      "URLS" = "https://yamtrack.smrq.net";
    };
    environmentFiles = [
      config.sops.secrets."yamtrack/env".path
    ];
    ports = [ "${toString config.smrq-net.ports.yamtrack}:8000" ];
    volumes = [
      "/var/lib/yamtrack/db:/yamtrack/db"
    ];
    dependsOn = [
      "yamtrack-redis"
    ];
    extraOptions = [
      "--network-alias=yamtrack"
      "--network=yamtrack_default"
    ];
  };

  virtualisation.oci-containers.containers."yamtrack-redis" = {
    image = "docker.io/library/redis:8-alpine";
    autoStart = true;
    volumes = [
      "yamtrack_redis_data:/data"
    ];
    extraOptions = [
      "--network-alias=redis"
      "--network=yamtrack_default"
    ];
  };

  systemd.services."podman-yamtrack-network" = {
    unitConfig.Description = "Podman network for Yamtrack";
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStop = "${pkgs.podman}/bin/podman network rm -f yamtrack_default";
    };
    script = ''
      ${pkgs.podman}/bin/podman network inspect yamtrack_default ||
      ${pkgs.podman}/bin/podman network create yamtrack_default
    '';
    wantedBy = [ "multi-user.target" ];
  };

  systemd.services."podman-yamtrack" = {
    requires = [ "podman-yamtrack-network.service" ];
    after = [ "podman-yamtrack-network.service" ];
  };

  systemd.services."podman-yamtrack-redis" = {
    requires = [ "podman-yamtrack-network.service" ];
    after = [ "podman-yamtrack-network.service" ];
  };

  sops = {
    secrets = {
      "yamtrack/env" = { };
    };
  };
}