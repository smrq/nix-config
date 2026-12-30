{
  config,
  lib,
  ...
}: {
  smrq-net.subdomains = [
    {
      subdomain = "koito";
      port = config.smrq-net.ports.koito;
    }
  ];

  services.koito = {
    enable = true;
    environment = {
      KOITO_LISTEN_PORT = config.smrq-net.ports.koito;
      KOITO_LOG_LEVEL = "debug";
      KOITO_DEFAULT_USERNAME_FILE = "%d/koito_username";
      KOITO_DEFAULT_PASSWORD_FILE = "%d/koito_password";
    };
  };

  systemd.services.koito.serviceConfig = {
    LoadCredential = [
      "koito_username:${config.sops.secrets."koito/username".path}"
      "koito_password:${config.sops.secrets."koito/password".path}"
    ];
  };

  sops = {
    secrets = {
      "koito/username" = { };
      "koito/password" = { };
    };
  };

  # CVE-2026-72591 can only be triggered by authenticated users
  nixpkgs.config.permittedInsecurePackages = [
    "koito-0.3.3"
  ];
}
