{
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,
}:
stdenvNoCC.mkDerivation {
  pname = "pikvm-packages";
  version = "0-unstable-2026-12-17";

  src = fetchFromGitHub {
    owner = "pikvm";
    repo = "packages";
    rev = "ff06b8af6129d359c34f70c8cbe0b31880952162";
    hash = "sha256-B8Y/7OcNDHUkNkHa98loJU5VA1e6VSh8boiQktjZZGA=";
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
