_: {
  programs.opencode = {
    enable = true;

    cli = {
      theme.name = "catppuccin";
      diffs.wrap = "word";
      session = {
        sidebar = "hide";
        scrollbar = false;
        thinking = "hide";
      };
      animations = true;
    };

    settings = {
      update = "disable";
      formatter = true;
    };

    validateFiles = {
      config = true;
      cli = true;
    };
  };
}
