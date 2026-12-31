{
  pkgs,
  ...
}:
{
  environment = {
    systemPackages = [
      pkgs.hyprlock
    ];

    etc."xdg/hypr/hyprlock.conf".source = ./hyprlock.conf;
  };

  security.pam.services.hyprlock = {
    enable = true;
    fprintAuth = false;
  };
}
