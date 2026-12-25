{
  username,
  ...
}:
{
  imports = [
    ../../modules/darwin
  ];

  home-manager.users.${username} = {
    imports = [
      ../../modules/shared
      ../../modules/gui/kitty.nix
      ../../modules/gui/vscodium.nix
    ];
  };
}
