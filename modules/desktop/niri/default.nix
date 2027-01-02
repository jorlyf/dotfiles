{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    inputs.catppuccin.nixosModules.catppuccin
    ./ashell
    ./fuzzel
    ./hyprlock
    ./mako
    ./regreet
  ];

  options = {
    niri-config-append-lines = lib.mkOption {
      type = lib.types.lines;
      default = "";
      description = "Строки, которые будут добавлены в начало config.kdl";
    };
  };

  config = {
    programs.niri = {
      enable = true;
      useNautilus = true;
    };

    environment = {
      sessionVariables.NIRI_CONFIG = "/etc/niri/config.kdl";
      etc."niri/config.kdl".text = ''
        ${config.niri-config-append-lines}

        ${builtins.readFile ./config.kdl}
      '';

      systemPackages = [
        pkgs.brightnessctl
        pkgs.catppuccin-cursors.frappeLavender
        pkgs.cliphist
        pkgs.libnotify
        pkgs.playerctl
        pkgs.swayidle
        pkgs.wl-clipboard
        pkgs.xwayland-satellite
      ];
    };

    catppuccin = {
      autoEnable = true;
      enable = true;
      flavor = "frappe";
      accent = "lavender";
    };

    xdg.portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-generic
      ];
      config.niri = {
        "org.freedesktop.impl.portal.RemoteDesktop" = "generic";
      };
    };
  };
}
