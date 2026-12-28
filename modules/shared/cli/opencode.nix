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
      cursor = {
        style = "underline";
        blinking = false;
      };
      animations = false;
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
