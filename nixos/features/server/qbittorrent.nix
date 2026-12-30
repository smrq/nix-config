{
  config,
  pkgs,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "qbittorrent";
      port = config.smrq-net.ports.qbittorrent;
    }
  ];

  services.qbittorrent = {
    enable = true;
    webuiPort = config.smrq-net.ports.qbittorrent;
    configFile = config.sops.templates."qbittorrent/config".path;
  };

  systemd.services.qbittorrent.serviceConfig = {
    SupplementaryGroups = [ "manatree" ];
    ReadWritePaths = [
      "/mnt/faerie/downloads"
    ];
  };

  sops = {
    secrets = {
      "qbittorrent/username" = { };
      "qbittorrent/password" = { };
      "qbittorrent/api_key" = { };
    };
    templates = {
      "qbittorrent/config" = {
        owner = config.services.qbittorrent.user;
        group = config.services.qbittorrent.group;
        content = ''
          [BitTorrent]
          Session\DefaultSavePath=/mnt/faerie/downloads
          Session\Interface=wg0
          Session\InterfaceName=wg0

          [WebUI]
          APIKey=${config.sops.placeholder."qbittorrent/api_key"}
          AlternativeUIEnabled=true
          Password_PBKDF2=${config.sops.placeholder."qbittorrent/password"}
          RootFolder=${pkgs.vuetorrent}/share/vuetorrent
          Username=${config.sops.placeholder."qbittorrent/username"}
        '';
      };
    };
  };
}
