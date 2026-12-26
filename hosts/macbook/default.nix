{
  pkgs,
  username,
  ...
}:
{
  imports = [
    ../../modules/darwin
  ];

  system.stateVersion = 7;

  networking = {
    hostName = "macbook";
    computerName = "macbook";
    localHostName = "macbook";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit username; };
    backupFileExtension = "bak";

    users.${username} = {
      imports = [
        ../../modules/shared/cli
        ../../modules/shared/gui/firefox.nix
        ../../modules/shared/gui/kitty.nix
        ../../modules/shared/gui/vscodium.nix
      ];

      home.packages = [ pkgs.rectangle ];
      home.stateVersion = "26.11";
    };
  };
}
