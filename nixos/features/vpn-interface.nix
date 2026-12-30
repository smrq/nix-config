{
  config,
  inputs,
  pkgs,
  ...
}:
let
  protonvpnWgConfgen = inputs.protonvpn-wg-confgen.packages.${pkgs.stdenv.hostPlatform.system}.default;
  protonUsername = "smrq";
  credentialId = "6bb8dea0-b91d-4d5e-8e4a-d02750a3caec";
  generateScript = pkgs.writeShellScript "generate-proton-wg" ''
    set -euo pipefail

    BW_SESSION="$(${pkgs.bitwarden-cli}/bin/bw unlock --passwordfile ${config.sops.secrets."vaultwarden/password".path} --raw)"
    CONFIG=/etc/wireguard/protonvpn.conf

    BW_SESSION=$BW_SESSION ${pkgs.bitwarden-cli}/bin/bw get password ${credentialId} | \
    ${protonvpnWgConfgen}/bin/protonvpn-wg-confgen \
      --username ${protonUsername} \
      --password-stdin \
      --countries US \
      --port-forwarding \
      --no-save \
      --output "$CONFIG"

    ${pkgs.gnused}/bin/sed -i \
      -e '/^\[Interface\]/a Table = off' \
      -e 's/^DNS[[:space:]]*=/# &/' \
      "$CONFIG"
  '';
in
{
  environment.systemPackages = with pkgs; [
    wireguard-tools
    inputs.protonvpn-wg-confgen.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  networking.wg-quick.interfaces.wg0 = {
    configFile = "/etc/wireguard/protonvpn.conf";
  };

  networking.interfaces.wg0.ipv4.routes = [
    {
      address = "10.2.0.1";
      prefixLength = 32;
    }
  ];

  systemd.tmpfiles.rules = [
    "d /etc/wireguard 0700 root root -"
  ];

  systemd.services.protonvpn-wg-generate = {
    description = "Generate the Proton WireGuard profile";
    serviceConfig = {
      Type = "oneshot";
      User = "root";
      StateDirectory = "protonvpn-wg-confgen";
      Environment = [
        "BITWARDENCLI_APPDATA_DIR=/var/lib/bw"
        "HOME=/var/lib/protonvpn-wg-confgen"
      ];
      ExecStart = generateScript;
    };
  };

  systemd.services.wg-quick-wg0 = {
    requires = [ "protonvpn-wg-generate.service" ];
    after = [ "protonvpn-wg-generate.service" ];
  };

  systemd.services.protonvpn-wg-rotate = {
    description = "Restart wg-quick-wg0 after regenerating its config";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.systemd}/bin/systemctl restart wg-quick-wg0.service";
    };
  };

  systemd.timers.protonvpn-wg-rotate = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
      RandomizedDelaySec = "1h";
    };
  };
}
