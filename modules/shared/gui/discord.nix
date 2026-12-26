{
  pkgs,
  ...
}:
{
  home.packages = [
    (pkgs.callPackage ../../../pkgs/discord-phoenix/package.nix { })
  ];
}
