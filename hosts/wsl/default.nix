{
  username,
  ...
}:
{
  imports = [
    ../../modules/nixos
  ];

  system.stateVersion = "26.11";

  networking.hostName = "wsl";

  wsl = {
    enable = true;
    defaultUser = username;
  };

  programs.nix-ld.enable = true;

  boot.enableContainers = true;
  virtualisation.containers.enable = true;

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
