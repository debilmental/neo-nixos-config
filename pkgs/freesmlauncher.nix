# Freesm Launcher — Prism Launcher fork with native Ely.by support and offline mode.
#
# The project's official flake package builds from source (no binary cache), so
# we wrap the prebuilt AppImage from the latest release with appimageTools.
# This downloads ~113 MiB instead of building the whole launcher.
{
  lib,
  fetchurl,
  appimageTools,
}:

appimageTools.wrapType2 (finalAttrs: {
  pname = "freesmlauncher";
  version = "2.3.2";

  src = fetchurl {
    name = "freesmlauncher-${finalAttrs.version}.AppImage";
    url = "https://github.com/FreesmTeam/FreesmLauncher/releases/download/${finalAttrs.version}/FreesmLauncher-Linux-x86_64.AppImage";
    hash = "sha256-ZIa6SOpjwTqefAMZ4fmjnpDwq7U1Em+vV1MRFidZw0s=";
  };

  extraInstallCommands = ''
    install -Dm444 ${finalAttrs.contents}/org.freesmlauncher.FreesmLauncher.desktop \
      $out/share/applications/org.freesmlauncher.FreesmLauncher.desktop
    install -Dm444 ${finalAttrs.contents}/share/icons/hicolor/256x256/apps/org.freesmlauncher.FreesmLauncher.png \
      $out/share/icons/hicolor/256x256/apps/org.freesmlauncher.FreesmLauncher.png
  '';

  meta = {
    description = "Minecraft launcher based on Prism Launcher with native Ely.by support";
    homepage = "https://github.com/FreesmTeam/FreesmLauncher";
    license = lib.licenses.gpl3Plus;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "freesmlauncher";
  };
})
