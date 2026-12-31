{
  imports = [
    ../features/system/nix.nix
    ../features/system/system.nix
    ../features/system/users.nix

    ../features/lan/avahi.nix
    ../features/lan/manatree.nix
    ../features/lan/wifi.nix

    ../features/server/actual-budget.nix
    ../features/server/audiobookshelf.nix
    ../features/server/dashboard.nix
    ../features/server/gonic.nix
    ../features/server/headscale.nix
    ../features/server/homepage.nix
    ../features/server/jellyfin.nix
    ../features/server/koito.nix
    ../features/server/lanraragi.nix
    ../features/server/multi-scrobbler.nix
    ../features/server/openssh.nix
    ../features/server/qbittorrent.nix
    ../features/server/qui.nix
    ../features/server/reverse-proxy.nix
    ../features/server/shelfmark.nix
    ../features/server/vaultwarden.nix
    ../features/server/vscode-server.nix
    ../features/server/yamtrack.nix
    
    ../features/ddns.nix
    ../features/restic.nix
    ../features/sops.nix
    ../features/ssh-agent.nix
    ../features/syncthing.nix
    ../features/tailscale.nix
    ../features/vpn-interface.nix
  ];
}
