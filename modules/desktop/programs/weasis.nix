{
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    pkgs.weasis
  ];

  environment.persistence."/persistent" = {
    users.jorlyf = {
      directories = [
        ".weasis"
      ];
    };
  };
}
