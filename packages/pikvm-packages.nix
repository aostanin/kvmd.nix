{
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,
}:
stdenvNoCC.mkDerivation {
  pname = "pikvm-packages";
  version = "0-unstable-2026-12-24";

  src = fetchFromGitHub {
    owner = "pikvm";
    repo = "packages";
    rev = "edccddd6b52032ce7eb7071830ebe6f36b5a63bb";
    hash = "sha256-hN27RyC+qqt6wnxlDw12iWIwzuKvu40Or1xiOEWmX/8=";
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
