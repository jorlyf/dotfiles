{
  inputs,
  pkgs,
  ...
}:
let
  goodix5f10 = pkgs.callPackage ./goodix.nix {
    src = inputs.goodix-driver;
  };
in
{
  services = {
    fprintd = {
      enable = true;
      tod.enable = true;
      tod.driver = goodix5f10;
    };

    udev.packages = [ goodix5f10 ];
  };

  security.pam.services = {
    login.fprintAuth = true;
    sudo.fprintAuth = true;
    greetd.fprintAuth = true;
  };
}
