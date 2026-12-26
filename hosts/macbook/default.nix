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

  # Discord Phoenix is unfree; allow only this package by name.
  nixpkgs.config.allowUnfreePredicate = pkg: pkgs.lib.getName pkg == "discord-phoenix";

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
        ../../modules/shared/gui/discord.nix
        ../../modules/shared/gui/firefox.nix
        ../../modules/shared/gui/kitty.nix
      ];

      home.packages = [ pkgs.rectangle ];
      home.stateVersion = "26.11";
    };
  };
}
