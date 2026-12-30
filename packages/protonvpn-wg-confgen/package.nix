{
  lib,
  buildGo127Module,
  fetchFromGitHub,
}:

let
  pname = "protonvpn-wg-confgen";
  version = "0.20.0";
in
buildGo127Module {
  inherit pname version;

  src = fetchFromGitHub {
    owner = "hatemosphere";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-e0Bhbn3xFVhlsIHirQLsdbJShU97+Su54sNnMQaDsuw=";
  };

  subPackages = [ "cmd/protonvpn-wg" ];
  vendorHash = "sha256-IkA3W5z3eL14rAb6yXqDeoh15WqEx33QF0GiD6htKCE=";

  postInstall = ''
    mv "$out/bin/protonvpn-wg" "$out/bin/protonvpn-wg-confgen"
  '';

  meta = {
    description = "Generate ProtonVPN WireGuard configurations from the command line";
    homepage = "https://github.com/hatemosphere/protonvpn-wg-confgen";
    license = lib.licenses.gpl3Only;
    mainProgram = "protonvpn-wg-confgen";
    platforms = lib.platforms.unix;
  };
}
