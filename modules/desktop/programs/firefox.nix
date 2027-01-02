{
  pkgs,
  ...
}:
{
  programs.firefox = {
    enable = true;

    preferences = {
      "media.ffmpeg.vaapi.enabled" = true;
      "media.hardware-video-decoding.force-enabled" = true;
      "media.rdd-ffmpeg.enabled" = true;

      "gfx.x11-egl.force-enabled" = false;
      "gfx.webrender.all" = true;

      "widget.dmabuf.force-enabled" = true;
      "media.av1.enabled" = true;

      "media.ffvpx.enabled" = false;

      # Отключаем встроенный MPRIS в Firefox, чтобы он не перебивал расширение
      "media.hardwaremediakeys.enabled" = false;
    };

    policies = {
      ExtensionSettings = {
        "plasma-browser-integration@kde.org" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/plasma-integration/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };

    nativeMessagingHosts.packages = [
      pkgs.kdePackages.plasma-browser-integration
    ];
  };

  environment = {
    sessionVariables = {
      MOZ_ENABLE_WAYLAND = "1";
      MOZ_DISABLE_RDD_SANDBOX = "1";
    };
    persistence."/persistent" = {
      users.jorlyf = {
        directories = [
          ".config/mozilla/firefox"
        ];
        files = [
          ".mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
        ];
      };
    };
  };
}
