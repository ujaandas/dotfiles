{
  username,
  ...
}:
{
  imports = [
    ../../modules/nixos
  ];

  home-manager.users.${username} = {
    imports = [
      ../../modules/shared
      ../../modules/gui/vscodium.nix
    ];
  };
}
