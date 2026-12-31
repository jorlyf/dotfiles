{
  config,
  lib,
  pkgs,
  ...
}:

let
  regreetExe = lib.getExe config.services.displayManager.regreet.package;
  niriExe = lib.getExe config.programs.niri.package;

  niriGreeterConfig = pkgs.writeText "niri-regreet.kdl" ''
    hotkey-overlay {
      skip-at-startup
    }

    input {
      touchpad {
        tap
      }
    }

    environment {
      GTK_USE_PORTAL "0"
      GDK_DEBUG "no-portals"
    }

    spawn-sh-at-startup "${regreetExe}; ${niriExe} msg action quit --skip-confirmation"
  '';
in
{
  services = {
    displayManager.regreet = {
      enable = true;
      theme.name = "Adwaita-dark";
      font = {
        name = "Cantarell";
        size = 16;
      };
    };

    greetd.settings.default_session = {
      command = lib.mkForce "${pkgs.dbus}/bin/dbus-run-session ${niriExe} --config ${niriGreeterConfig}";
      user = "greeter";
    };
  };
}
