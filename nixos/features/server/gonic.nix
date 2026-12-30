{
  config,
  ...
} :{
  smrq-net.subdomains = [
    {
      subdomain = "sub";
      port = config.smrq-net.ports.gonic;
    }
  ];

  systemd.tmpfiles.rules = [
    "d /var/lib/gonic 0755 root root -"
  ];

  # Manual config:
  # Scrobbling
  # - Server address: https://multiscrobbler.smrq.net
  # - Token: copy from SOPS
  virtualisation.oci-containers.containers.gonic = {
    environment = {
      GONIC_LISTEN_ADDR = "0.0.0.0:${toString config.smrq-net.ports.gonic}";
      GONIC_MUSIC_PATH = "/music,/my-music";
    };
    image = "docker.io/sentriz/gonic:latest";
    autoStart = true;
    ports = [ "${toString config.smrq-net.ports.gonic}:${toString config.smrq-net.ports.gonic}" ];
    volumes = [
      "/var/lib/gonic/data:/data"
      "/var/lib/gonic/cache:/cache"
      "/var/lib/gonic/playlists:/playlists"
      "/mnt/faerie/Music:/music:ro"
      "/mnt/faerie/My Music:/my-music:ro"
    ];
  };
}
