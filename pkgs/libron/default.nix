{ lib, stdenvNoCC, fetchzip }:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "libron";
  version = "0.33";

  src = fetchzip {
    url = "https://github.com/nicoverbruggen/libron/releases/download/v${finalAttrs.version}/Libron.zip";
    hash = "sha256-/C0FkiMAms4woWo5aVO3g4nJ0r9dwjjmKvtXBeYl02s=";
    stripRoot = false;
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    find . \( -name '*.ttf' -o -name '*.otf' \) -exec install -Dm444 -t $out/share/fonts/truetype {} +
    runHook postInstall
  '';

  meta = {
    description = "Manually tuned revision of Readerly, optimized for digital reading";
    homepage = "https://github.com/nicoverbruggen/libron";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
