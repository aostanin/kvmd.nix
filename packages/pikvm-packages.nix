{
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,
}:
stdenvNoCC.mkDerivation {
  pname = "pikvm-packages";
  version = "0-unstable-2026-11-29";

  src = fetchFromGitHub {
    owner = "pikvm";
    repo = "packages";
    rev = "7e748be19e3eb462f604acf8a6d019f8e94cdb95";
    hash = "sha256-qX/GUCjA2DB41U40iycfb4lCDedLXMcNslMfavkqvhU=";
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
