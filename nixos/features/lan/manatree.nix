{
  config,
  lib,
  pkgs,
  username,
  ...
}: {
  imports = [
    ../sops.nix
  ];
  
  environment.systemPackages = with pkgs; [
    cifs-utils
  ];

  users.groups.manatree.gid = 1001;
  users.users.${username}.extraGroups = [ "manatree" ];

  fileSystems."/mnt/faerie" = {
    device = "//manatree.tailnet.smrq.net/faerie";
    fsType = "cifs";
    options = [
      "x-systemd.automount"
      "noauto"
      "nounix"
      "nobrl"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
      "uid=${builtins.toString config.users.users.${username}.uid}"
      "gid=${builtins.toString config.users.groups.manatree.gid}"
      "file_mode=0664"
      "dir_mode=0775"
      "rw"
      "credentials=${config.sops.templates."smb-secrets-manatree".path}"
    ];
  };

  services.samba.enable = true;

  sops = {
    secrets = {
      "smb/manatree/username" = { };
      "smb/manatree/password" = { };
    };
    templates = {
      "smb-secrets-manatree" = {
        content = ''
          username=${config.sops.placeholder."smb/manatree/username"}
          password=${config.sops.placeholder."smb/manatree/password"}
        '';
      };
    };
  };
}
