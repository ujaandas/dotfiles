{
  pkgs,
  ...
}:
let
  ublockOrigin = pkgs.fetchFirefoxAddon {
    name = "ublock-origin";
    url = "https://addons.mozilla.org/firefox/downloads/file/5456990/ublock_origin-1.78.2.xpi";
    hash = "sha256-jiq3pTJQs1QzGP5b+YxQFzMylrXSTWBwrdZxQoGNEP4=";
    fixedExtid = "uBlock0@raymondhill.net";
  };

  # fetchFirefoxAddon places the XPI at the package root, while Home Manager
  # expects it under share/mozilla/extensions/<Firefox UUID>/.
  ublockOriginPackage = pkgs.runCommand "ublock-origin-firefox-extension" { } ''
    install -d "$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
    ln -s ${ublockOrigin}/uBlock0@raymondhill.net.xpi \
      "$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}/uBlock0@raymondhill.net.xpi"
  '';
in
{
  programs.firefox = {
    enable = true;

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      extensions = {
        force = true;
        packages = [ ublockOriginPackage ];

        settings."uBlock0@raymondhill.net".settings = {
          selectedFilterLists = [
            "ublock-filters"
            "ublock-badware"
            "ublock-privacy"
            "ublock-unbreak"
            "ublock-quick-fixes"
          ];
        };
      };

      settings = {
        # Vertical tabs on the right
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "sidebar.position_start" = false;

        # Native tab groups
        "browser.tabs.groups.enabled" = true;

        # Preserve pinned tabs and groups across restarts
        "browser.startup.page" = 3;
        "browser.sessionstore.resume_from_crash" = true;

        # Auto-enable Nix-installed extensions
        "extensions.autoDisableScopes" = 0;
      };
    };
  };
}
