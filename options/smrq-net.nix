{
  lib,
  ...
}: {
  options.smrq-net = {
    ip = {
      v4 = lib.mkOption {
        type = lib.types.str;
        description = "Local IPv4 address for services running on smrq.net";
      };
      v6 = lib.mkOption {
        type = lib.types.str;
        description = "Local IPv6 address for services running on smrq.net";
      };
    };
    ports = builtins.mapAttrs (service: port: lib.mkOption {
      type = lib.types.port;
      description = "Listening port for ${service} service";
      default = port;
    }) {
      prometheus = 3020;
      prometheus-node = 3021;
      prometheus-blackbox = 3022;
      lanraragi = 3069;
      lanraragi-redis = 3070;
      koito = 4110;
      grafana = 4455;
      gonic = 4747;
      actual = 5006;
      wayvnc = 5900;
      qbittorrent = 7475;
      qui = 7476;
      audiobookshelf = 8012;
      abs-agg = 8013;
      yamtrack = 8014;
      homepage = 8082;
      shelfmark = 8084;
      headscale = 8085;
      headplane = 8086;
      jellyfin = 8096;
      vaultwarden = 8222;
      multi-scrobbler = 9078;
    };
    subdomains = lib.mkOption {
      type = lib.types.listOf (
        lib.types.submodule {
          options = {
            subdomain = lib.mkOption {
              type = lib.types.strMatching "[a-zA-Z0-9-]+";
              description = "Subdomain label";
            };
            port = lib.mkOption {
              type = lib.types.port;
              description = "Local port to reverse proxy to";
            };
            public = lib.mkOption {
              type = lib.types.bool;
              description = "Whether this subdomain is publicly accessible";
              default = false;
            };
          };
        }
      );
      default = [ ];
      description = "Subdomains of smrq.net and their local proxy ports.";
    };
  };
}
