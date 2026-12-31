{
  lib,
  stdenv,
  src,
  meson,
  ninja,
  pkg-config,
  libfprint-tod,
  openssl,
  gusb,
  glib,
  opencv,
  libusb1,
}:

stdenv.mkDerivation {
  pname = "goodix-5f10-tod";
  version = "0.1";

  driverPath = "/lib/libfprint-2/tod-1";

  inherit src;

  NIX_CFLAGS_COMPILE = [
    "-I${libfprint-tod}/include/libfprint-2"
  ];

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
  ];

  buildInputs = [
    libfprint-tod
    openssl
    gusb
    glib
    opencv
    libusb1
  ];

  dontConfigure = true;

  buildPhase = ''
    runHook preBuild
    meson setup build
    meson compile -C build
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/libfprint-2/tod-1
    mkdir -p $out/lib/udev/rules.d

    install -Dm755 \
      build/libfprint-tod-goodix5f10.so \
      $out/lib/libfprint-2/tod-1/libfprint-tod-goodix5f10.so

    install -Dm644 \
      packaging/70-goodix-5f10.rules \
      $out/lib/udev/rules.d/70-goodix-5f10.rules

    runHook postInstall
  '';

  meta = {
    description = "Goodix 27c6:5f10 fingerprint reader TOD driver";
    homepage = "https://github.com/levantez/goodix-5f10-linux-driver";
    license = lib.licenses.lgpl21Plus;
    platforms = lib.platforms.linux;
  };
}
