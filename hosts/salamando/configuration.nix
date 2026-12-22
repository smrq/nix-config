{
  hostname,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ./file-systems.nix
    ./graphics.nix
    ./mouse.nix
    ../../nixos/flavors/desktop.nix
  ];

  smrq-net.ip = {
    v4 = "100.64.0.2";
    v6 = "fd7a:115c:a1e0::2";
  };

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  networking.hostName = hostname;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
