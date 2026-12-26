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
        # Sidebar / vertical tabs
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "sidebar.position_start" = false; # tabs on the right
        "sidebar.visibility" = "expand-on-hover";
        "sidebar.animation.enabled" = true;
        "sidebar.animation.duration-ms" = 150;

        # Tab groups
        "browser.tabs.groups.enabled" = true;

        # Preserve pinned tabs and groups across restarts
        "browser.startup.page" = 3; # restore previous session
        "browser.sessionstore.resume_from_crash" = true;

        # Auto-enable Nix-installed extensions
        "extensions.autoDisableScopes" = 0;

        # Compact density / Zen-like chrome
        "browser.compactmode.show" = true;
        "browser.uidensity" = 1;

        # Keep bookmarks bar available to the autohide toolbox CSS
        "browser.toolbars.bookmarks.visibility" = "always";

        # Needed for userChrome/userContent customizations
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      };

      userChrome = builtins.readFile ./autohide_toolbox.css + "\n" + builtins.readFile ./zen.css;
      userContent = builtins.readFile ./userContent.css;
    };
  };
}
