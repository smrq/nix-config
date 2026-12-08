{
  config,
  inputs,
  ...
}: {
  imports = [ inputs.headscale.nixosModules.default ];

  smrq-net.subdomains = [
    {
      subdomain = "tailscale";
      port = config.smrq-net.ports.headscale;
      public = true;
    }
  ];

  services.headscale = {
    enable = true;
    settings = {
      listen_addr = "127.0.0.1:${toString config.smrq-net.ports.headscale}";
      dns = {
        base_domain = "tailnet.smrq.net";
        override_local_dns = true;
        nameservers.global = [
          "1.1.1.1"
          "1.0.0.1"
          "8.8.8.8"
          "8.8.4.4"
        ];
        extra_records = builtins.concatMap
          (entry: [
            {
              name = "${entry.subdomain}.smrq.net";
              type = "A";
              value = config.smrq-net.ip.v4;
            }
            {
              name = "${entry.subdomain}.smrq.net";
              type = "AAAA";
              value = config.smrq-net.ip.v6;
            }
          ])
          (builtins.filter (entry: !entry.public) config.smrq-net.subdomains);
      };
      server_url = "https://tailscale.smrq.net";
      logtail.enabled = false;
    };
  };
}
