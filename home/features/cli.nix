{
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    bitwarden-cli
    bws
    eza
    fzf
    nixfmt
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;
  };
}
