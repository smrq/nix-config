{
  config,
  pkgs,
  ...
}:
let
  shelfmark191 = pkgs.shelfmark.overrideAttrs (oldAttrs: rec {
    version = "1.9.1";
    src = pkgs.fetchFromGitHub {
      owner = "calibrain";
      repo = "shelfmark";
      tag = "v${version}";
      hash = "sha256-igIsOlDLcJ5jlfgDFIYYGjg2z7xMJ0erxW9T3P+W1/M=";
    };
    pythonPath = (oldAttrs.pythonPath or [ ]) ++ [
      pkgs.python314Packages.brotli
    ];
  });
in
{
  smrq-net.subdomains = [
    {
      subdomain = "shelfmark";
      port = config.smrq-net.ports.shelfmark;
    }
  ];

  services.shelfmark = {
    enable = true;
    package = shelfmark191;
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
