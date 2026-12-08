{
  config,
  pkgs,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "media";
      port = config.smrq-net.ports.jellyfin; # Configured in web UI; default 8096
    }
  ];

  environment.systemPackages = with pkgs; [
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
  ];

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };

  services = {
    jellyfin = {
      enable = true;
    };
  };
}
