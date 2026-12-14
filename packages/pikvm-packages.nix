{
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,
}:
stdenvNoCC.mkDerivation {
  pname = "pikvm-packages";
  version = "0-unstable-2026-12-08";

  src = fetchFromGitHub {
    owner = "pikvm";
    repo = "packages";
    rev = "aa88afeea7b3330fbbedf10d129abc94bfa0b436";
    hash = "sha256-2S4Mkdvps6jIdmAE40/at2j9avX+4rizX1R5Yv/drgU=";
  };

  dontConfigure = true;
  dontBuild = true;
  installPhase = ''
    runHook preInstall
    cp -a . "$out"
    runHook postInstall
  '';

  passthru.updateScript = nix-update-script {extraArgs = ["--flake" "--version=branch"];};
}
