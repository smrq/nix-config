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
}
