{
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,
}:
stdenvNoCC.mkDerivation {
  pname = "pikvm-packages";
  version = "0-unstable-2026-12-04";

  src = fetchFromGitHub {
    owner = "pikvm";
    repo = "packages";
    rev = "851a5476dfabdd6a3cd48336fc1b34511126bd2e";
    hash = "sha256-PzmDf02bKBQ3Lp+k9K9K52Pf/3XpN5NjpSGWo4cU4Pk=";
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
