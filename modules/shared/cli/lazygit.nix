_: {
  programs.lazygit = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      gui.theme = {
        lightTheme = false;
        activeBorderColor = [
          "#b4befe"
          "bold"
        ];
        inactiveBorderColor = [ "#6c7086" ];
        searchingActiveBorderColor = [
          "#f9e2af"
          "bold"
        ];
        optionsTextColor = [ "#89b4fa" ];
        selectedLineBgColor = [ "#313244" ];
        inactiveViewSelectedLineBgColor = [ "#45475a" ];
        cherryPickedCommitFgColor = [ "#89b4fa" ];
        cherryPickedCommitBgColor = [ "#45475a" ];
        markedBaseCommitFgColor = [ "#89b4fa" ];
        markedBaseCommitBgColor = [ "#45475a" ];
        unstagedChangesColor = [ "#f38ba8" ];
        defaultFgColor = [ "#cdd6f4" ];
      };
    };
  };
}
