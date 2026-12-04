{
  lib,
  ...
}: {
  options.smrq-net.subdomains = lib.mkOption {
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
        };
      }
    );
    default = [ ];
    description = "Subdomains of smrq.net and their local proxy ports.";
  };
}
