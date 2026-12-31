{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  services.gnome.gnome-keyring.enable = lib.mkForce false;

  security = {
    polkit = {
      enable = true;
    };

    pam = {
      services = {
        login.enableGnomeKeyring = lib.mkForce false;
        polkit-1.fprintAuth = true;
      };
    };
  };

  age.identityPaths = [
    "/persistent/etc/ssh/ssh_host_ed25519_key"
  ];

  environment.systemPackages = [
    inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.polkit_gnome
  ];

  security.sudo.extraConfig = ''
    Defaults lecture=never
  '';
}
