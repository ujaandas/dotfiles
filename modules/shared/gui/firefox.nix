{
  pkgs,
  ...
}:
{
  home.packages = [
    pkgs.firefox-unwrapped
  ];
}
