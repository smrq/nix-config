{
  config,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "home";
      port = config.smrq-net.ports.homepage;
    }
  ];

  services.homepage-dashboard = {
    enable = true;
    allowedHosts = "home.smrq.net";
    listenPort = config.smrq-net.ports.homepage;
    services = [
      {
        "Media" = [
          {
            "Jellyfin" = {
              description = "Media streaming server";
              href = "https://media.smrq.net/";
              icon = "jellyfin.svg";
            };
          }
          {
            "Audiobookshelf" = {
              description = "Audiobook streaming server";
              href = "https://audiobookshelf.smrq.net/";
              icon = "audiobookshelf.svg";
            };
          }
          {
            "Shelfmark" = {
              description = "Book and audiobook download frontend";
              href = "https://shelfmark.smrq.net/";
              icon = "sh-shelfmark.svg";
            };
          }
          {
            "LANraragi" = {
              description = "Manga server";
              href = "https://manga.smrq.net/";
              icon = "lanraragi.png";
            };
          }
          {
            "qui" = {
              description = "BitTorrent client frontend";
              href = "https://torrent.smrq.net/";
              icon = "qui.svg";
            };
          }
          {
            "Gonic" = {
              description = "Music streaming server";
              href = "https://sub.smrq.net/";
              icon = "gonic.svg";
            };
          }
        ];
      }
      {
        "Analytics" = [
          {
            "Actual Budget" = {
              description = "Personal finance application";
              href = "https://budget.smrq.net/";
              icon = "actual-budget.svg";
            };
          }
          {
            "Koito" = {
              description = "Music listening tracker";
              href = "https://koito.smrq.net/";
              icon = "koito.svg";
            };
          }
          {
            "Yamtrack" = {
              description = "Collection tracker";
              href = "https://yamtrack.smrq.net/";
              icon = "yamtrack-light.svg";
            };
          }
        ];
      }
      {
        "Infrastructure" = [
          {
            "Vaultwarden" = {
              description = "Password and secret manager";
              href = "https://bitwarden.smrq.net/";
              icon = "vaultwarden-light.svg";
            };
          }
          {
            "Grafana" = {
              description = "System health metrics";
              href = "https://dashboard.smrq.net/";
              icon = "grafana.svg";
            };
          }
          {
            "qBittorrent" = {
              description = "BitTorrent client";
              href = "https://qbittorrent.smrq.net/";
              icon = "qbittorrent.svg";
            };
          }
          {
            "Multi Scrobbler" = {
              description = "Connects music listening activity with scrobblers";
              href = "https://multiscrobbler.smrq.net/";
              icon = "multi-scrobbler.svg";
            };
          }
        ];
      }
    ];
    settings = {
      title = "smrq.net | home";
      favicon = "https://smrq.net/icon/favicon.ico";
      headerStyle = "clean";
      background = {
        image = "https://github.com/iamdabe/Homepage-Dashboard/blob/main/background.jpg?raw=true";
        opacity = 50;
      };
      cardBlur = "md";
    };
    widgets = [
      { resources = { label = "honeyb"; cpu = true; memory = true; }; }
      { resources = { label = "manatree"; disk = [ "/mnt/faerie" ]; }; }
      { search = { provider = "duckduckgo"; target = "_blank"; }; }
    ];
  };
}
