{
  osConfig,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    wayvnc
  ];

  xdg.configFile."wayvnc/config".text = ''
    address=${osConfig.smrq-net.ip.v4}
    port=${builtins.toString osConfig.smrq-net.ports.wayvnc}
  '';
}
