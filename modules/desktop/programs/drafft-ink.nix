{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  cargoToml = lib.importTOML "${inputs.drafftink}/Cargo.toml";

  baseVersion = cargoToml.workspace.package.version or cargoToml.package.version or "0.0.0";

  rev = inputs.drafftink.shortRev or "dirty";
  version = "${baseVersion}-unstable-${rev}";

  runtimeLibs = [
    pkgs.vulkan-loader
    pkgs.libGL
    pkgs.wayland
    pkgs.libxkbcommon
    pkgs.libx11
    pkgs.libxcursor
    pkgs.libxrandr
    pkgs.libxi
  ];

  drafftink = pkgs.rustPlatform.buildRustPackage {
    pname = "drafftink";
    version = version;
    src = inputs.drafftink;

    cargoHash = "sha256-V9ZHZlcB0o2Poz4txPF119W44paPh0fbTlYHzffXpdQ=";

    cargoBuildFlags = [
      "-p"
      "drafftink"
      "-p"
      "drafftink-headless"
      "--features"
      "drafftink/hand-fonts"
    ];

    nativeBuildInputs = [
      pkgs.pkg-config
      pkgs.makeWrapper
      pkgs.wrapGAppsHook3
      pkgs.copyDesktopItems
    ];

    buildInputs = [
      pkgs.gtk3
      pkgs.glib
    ]
    ++ runtimeLibs;

    desktopItems = [
      (pkgs.makeDesktopItem {
        name = "drafftink";
        desktopName = "Drafft.ink";
        comment = "Collaborative whiteboard built with Rust and WebGPU";
        exec = "drafftink";
        icon = "${inputs.drafftink}/packaging/icons/logo-original.png";
        terminal = false;
        categories = [
          "Graphics"
          "Office"
        ];
      })
    ];

    dontWrapGApps = true;
    postFixup = ''
      wrapProgram $out/bin/drafftink \
        "''${gappsWrapperArgs[@]}" \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
    '';

    doCheck = false;
  };

  # Запуск в X11, так как в Wayland низкий ФПС из-за Presentation Mode = Fifo.
  drafftinkWrapped = pkgs.symlinkJoin {
    name = "drafftink-wrapped-${version}";
    paths = [ drafftink ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/drafftink \
        --unset WAYLAND_DISPLAY
    '';
  };
in
{
  environment.systemPackages = [
    drafftinkWrapped
  ];
}
