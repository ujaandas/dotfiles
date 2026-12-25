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

  home-manager.users.${username} = {
    imports = [
      ../../modules/shared
      ../../modules/gui/kitty.nix
      ../../modules/gui/vscodium.nix
    ];

    home.stateVersion = "26.11";
  };
}
