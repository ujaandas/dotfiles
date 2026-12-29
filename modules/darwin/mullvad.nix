{
  config,
  lib,
  pkgs,
  ...
}:
let
  mullvadLogin = import ../../pkgs/mullvad-login.nix { inherit pkgs; };
in
{
  age.secrets.mullvad-account = {
    file = ../../secrets/mullvad-account.age;
    owner = "root";
    group = "wheel";
    mode = "0400";
  };

  launchd.daemons.mullvad-daemon = {
    command = "${pkgs.mullvad}/bin/mullvad-daemon --disable-stdout-timestamps";
    serviceConfig = {
      RunAtLoad = true;
      KeepAlive = true;
      ProcessType = "Background";
      StandardOutPath = "/var/log/mullvad-daemon.log";
      StandardErrorPath = "/var/log/mullvad-daemon.err.log";
    };
  };

  launchd.daemons.mullvad-login = {
    command = "${mullvadLogin}/bin/mullvad-login ${lib.escapeShellArg config.age.secrets.mullvad-account.path}";
    serviceConfig = {
      RunAtLoad = true;
      KeepAlive.SuccessfulExit = false;
      ThrottleInterval = 30;
      ProcessType = "Background";
      StandardOutPath = "/var/log/mullvad-login.log";
      StandardErrorPath = "/var/log/mullvad-login.err.log";
    };
  };
}
