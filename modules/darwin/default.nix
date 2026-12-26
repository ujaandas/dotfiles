{
  lib,
  username ? "ooj",
  ...
}:
{
  imports = [
    ../common.nix
    ./homebrew.nix
    ./system.nix
  ];

  home-manager = {
    sharedModules = [
      { targets.darwin.linkApps.enable = false; }
    ];
    users.${username}.home.homeDirectory = lib.mkForce "/Users/${username}";
  };

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
    isHidden = false;
  };
}
