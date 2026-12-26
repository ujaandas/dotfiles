{
  pkgs,
  ...
}:
{
  programs.firefox = {
    enable = true;

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      extensions.packages = [
        (pkgs.fetchFirefoxAddon {
          name = "ublock-origin";
          url = "https://addons.mozilla.org/firefox/downloads/file/5456990/ublock_origin-1.78.2.xpi";
          hash = "sha256-jiq3pTJQs1QzGP5b+YxQFzMylrXSTWBwrdZxQoGNEP4=";
          fixedExtid = "uBlock0@raymondhill.net";
        })
      ];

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
