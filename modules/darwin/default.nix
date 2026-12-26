{
  lib,
  username ? "ooj",
  ...
}:
{
  imports = [
    ../common.nix
    ./system.nix
  ];

  home-manager = {
    sharedModules = [
      # Keep Home Manager from linking GUI apps into /Applications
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
