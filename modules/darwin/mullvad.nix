{ pkgs, ... }: {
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
}
