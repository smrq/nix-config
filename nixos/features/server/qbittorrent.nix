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

  systemd.services.protonvpn-qbittorrent-port-sync = {
    description = "Renew Proton VPN NAT-PMP port and sync to qBittorrent";
    after = [ "network-online.target" "wg-quick-wg0.service" "qbittorrent.service" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Restart = "always";
      RestartSec = 5;
      LoadCredential = [
        "qbt_api_key:${config.sops.secrets."qbittorrent/api_key".path}"
      ];
      Environment = [
        "GATEWAY=10.2.0.1"
        "QBT_URL=http://127.0.0.1:${builtins.toString config.smrq-net.ports.qbittorrent}"
      ];
    };

    script = ''
      set -euo pipefail
      QBT_API_KEY="$(< "$CREDENTIALS_DIRECTORY/qbt_api_key")"
      LAST_PORT=""

      while true; do
        TCP_OUT="$(${pkgs.libnatpmp}/bin/natpmpc -g "$GATEWAY" -a 1 0 tcp 60 2>/dev/null || true)"
        ${pkgs.libnatpmp}/bin/natpmpc -g "$GATEWAY" -a 1 0 udp 60 >/dev/null 2>&1 || true

        PORT="$(${pkgs.coreutils}/bin/printf '%s\n' "$TCP_OUT" \
          | ${pkgs.gnugrep}/bin/grep -oE 'Mapped public port [0-9]+' \
          | ${pkgs.gawk}/bin/awk '{print $4}' || true)"

        if [ -n "$PORT" ] && [ "$PORT" != "$LAST_PORT" ]; then
          ${pkgs.curl}/bin/curl -fsS -X POST "$QBT_URL/api/v2/app/setPreferences" \
            -H "Authorization: Bearer $QBT_API_KEY" \
            --data-urlencode "json={\"listen_port\":$PORT,\"upnp\":false}" >/dev/null

          echo "Updated qBittorrent listen_port to $PORT"
          LAST_PORT="$PORT"
        fi

        ${pkgs.coreutils}/bin/sleep 45
      done
    '';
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
