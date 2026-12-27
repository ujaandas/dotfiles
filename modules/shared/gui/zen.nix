_: {
  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    policies.ExtensionSettings = {
      "uBlock0@raymondhill.net" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        installation_mode = "force_installed";
        default_area = "navbar";
      };
    };
  };
}
