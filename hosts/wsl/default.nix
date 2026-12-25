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

  users.users.${username} = {
    name = username;
    isNormalUser = true;
    home = "/home/${username}";
  };

  home-manager.users.${username} = {
    imports = [
      ../../modules/shared
      ../../modules/gui/vscodium.nix
    ];

    home.stateVersion = "26.11";
  };
}
