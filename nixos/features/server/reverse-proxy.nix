{
  config,
  ...
}:
{
  networking.firewall.allowedTCPPorts = [
    80
    443
  ];

  services.caddy = {
    enable = true;
    virtualHosts = builtins.listToAttrs (
      map (entry: {
        name = "${entry.subdomain}.smrq.net";
        value.extraConfig = ''
          ${if entry.public then "" else ''
            @notTailnet not remote_ip 100.64.0.0/10 fd7a:115c:a1e0::/48
            respond @notTailnet "Forbidden" 403
          ''}
          encode zstd gzip
          reverse_proxy http://localhost:${toString entry.port} {
            header_up True-Client-IP {remote_host}
            header_up X-Real-IP {remote_host}
          }
          tls ${config.security.acme.certs."smrq.net".directory}/fullchain.pem ${config.security.acme.certs."smrq.net".directory}/key.pem
        '';
      }) config.smrq-net.subdomains
    );
  };

  security.acme = {
    acceptTerms = true;
    defaults.email = "smrq@smrq.net";
    certs = {
      "smrq.net" = {
        domain = "*.smrq.net";
        dnsProvider = "cloudflare";
        environmentFile = config.sops.templates."acme/env".path;
        group = config.services.caddy.group;
        reloadServices = [ "caddy.service" ];
      };
    };
  };

  sops = {
    secrets = {
      "cloudflare/edit_zone_dns_token" = { };
    };
    templates = {
      "acme/env" = {
        mode = "0400";
        content = ''
          CLOUDFLARE_DNS_API_TOKEN=${config.sops.placeholder."cloudflare/edit_zone_dns_token"}
        '';
      };
    };
  };
}
