{
  lib,
  pkgs,
  username ? "ooj",
  ...
}:
{
  imports = [
    ../common.nix
  ];

  # Install git system-wide
  programs.git.enable = true;

  # Configure userspace
  users.users.${username} = {
    name = username;
    isNormalUser = true;
    home = "/home/${username}";
    shell = pkgs.zsh;
    uid = lib.mkForce 1001;
  };
}
