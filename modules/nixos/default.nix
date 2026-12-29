{
  config,
  lib,
  pkgs,
  username,
  ...
}:
let
  mullvadLogin = import ../../pkgs/mullvad-login.nix { inherit pkgs; };
in
{
  imports = [
    ../common.nix
  ];

  # Install git system-wide
  programs.git.enable = true;

  # Mullvad VPN daemon and CLI service
  services.mullvad-vpn.enable = true;

  age.secrets.mullvad-account = {
    file = ../../secrets/mullvad-account.age;
    owner = "root";
    group = "root";
    mode = "0400";
  };

  systemd.services.mullvad-login = {
    description = "Log in to the configured Mullvad account";
    wantedBy = [ "multi-user.target" ];
    wants = [ "mullvad-daemon.service" ];
    after = [ "mullvad-daemon.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${mullvadLogin}/bin/mullvad-login ${lib.escapeShellArg config.age.secrets.mullvad-account.path}";
      Restart = "on-failure";
      RestartSec = "30s";
    };
  };

  # Configure userspace
  users.users.${username} = {
    name = username;
    isNormalUser = true;
    home = "/home/${username}";
    shell = pkgs.zsh;
    uid = lib.mkForce 1001;
  };
}
