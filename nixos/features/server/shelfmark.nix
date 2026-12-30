{
  config,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "shelfmark";
      port = config.smrq-net.ports.shelfmark;
    }
  ];

  services.shelfmark = {
    enable = true;
    environment.FLASK_PORT = config.smrq-net.ports.shelfmark;
  };

  systemd.services.shelfmark.serviceConfig = {
    SupplementaryGroups = [ "manatree" ];
    ReadWritePaths = [
      "/mnt/faerie/Audiobooks"
      "/mnt/faerie/Books"
    ];
  };
}
