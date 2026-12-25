{
  username,
  ...
}:
{
  imports = [
    ../../modules/darwin
  ];

  system.stateVersion = 7;

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit username; };
    backupFileExtension = "bak";

    users.${username} = {
      imports = [
        ../../modules/shared/cli
        ../../modules/shared/gui/kitty.nix
        ../../modules/shared/gui/vscodium.nix
      ];

      home.stateVersion = "26.11";
    };
  };
}
