# ytm-rs pré-compilado (release oficial), para não compilar o Rust com LTO no rebuild.
# Baseado no linux/package.nix do próprio projeto, mas usando o binário do release.
{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  wrapGAppsHook3,

  alsa-lib,
  dbus,
  fontconfig,
  glib-networking,
  gsettings-desktop-schemas,
  gst_all_1,
  gtk3,
  libayatana-appindicator,
  libGL,
  libx11,
  libxkbcommon,
  libxcursor,
  libxi,
  libxrandr,
  openssl,
  pulseaudio,
  vulkan-loader,
  wayland,
  webkitgtk_4_1,
}:

stdenv.mkDerivation {
  pname = "ytm-rs-bin";
  version = "0.4.1";

  src = fetchurl {
    url = "https://github.com/grapedjuice/ytm-rs/releases/download/v0.4.1/ytm-rs-0.4.1-linux-x86_64.tar.gz";
    hash = "sha256-XqhVMXx/VLEo/ENe4xLPkTXew1FqwXETylRWINCSSjE=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    wrapGAppsHook3
  ];

  buildInputs = [
    alsa-lib
    dbus
    fontconfig
    glib-networking
    gsettings-desktop-schemas
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gtk3
    libayatana-appindicator
    libGL
    libx11
    libxkbcommon
    libxcursor
    libxi
    libxrandr
    openssl
    vulkan-loader
    wayland
    webkitgtk_4_1
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 ytm-rs $out/bin/ytm-rs
    install -Dm644 ytm-rs.desktop $out/share/applications/ytm-rs.desktop
    install -Dm644 ytm-rs.png $out/share/icons/hicolor/256x256/apps/ytm-rs.png
    install -Dm644 LICENSE $out/share/licenses/ytm-rs/LICENSE
    install -Dm644 LICENSE-openssl.txt $out/share/licenses/ytm-rs/LICENSE-openssl.txt

    runHook postInstall
  '';

  # Bibliotecas carregadas em tempo de execução (tray, Wayland/X11, WebKitGTK, GStreamer)
  # e o `parec` do PulseAudio, usado pelo "Recognize song".
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath [
          libayatana-appindicator
          libGL
          libx11
          libxkbcommon
          libxcursor
          libxi
          libxrandr
          vulkan-loader
          wayland
          webkitgtk_4_1
          gtk3
          gst_all_1.gst-plugins-base
          gst_all_1.gst-plugins-good
        ]
      }"
      --suffix PATH : "${lib.makeBinPath [ pulseaudio ]}"
    )
  '';

  meta = {
    description = "Native YouTube Music client (prebuilt Linux release)";
    homepage = "https://github.com/grapedjuice/ytm-rs";
    license = lib.licenses.gpl3Only;
    mainProgram = "ytm-rs";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
}
