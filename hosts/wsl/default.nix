{
  username,
  ...
}:
{
  imports = [
    ../../modules/nixos
  ];

  system.stateVersion = "26.11";

  wsl = {
    enable = true;
    defaultUser = username;
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit username; };
    backupFileExtension = "bak";

    users.${username} = {
      imports = [
        ../../modules/shared/cli
        ../../modules/shared/gui/vscodium.nix
      ];

      home.stateVersion = "26.11";
    };
  };
}
