_: {
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      user = {
        name = "Ujaan Das";
        email = "ujaandas03@gmail.com";
      };
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;

    options = {
      navigate = true;
      light = false;
      line-numbers = true;
      side-by-side = false;
      features = "decorations";
      whitespace-error-style = "22 reverse";

      decorations = {
        commit-decoration-style = "bold #b4befe box ul";
        file-style = "bold #89b4fa";
        file-decoration-style = "#6c7086 ul";
        hunk-header-style = "file line-number syntax";
        hunk-header-decoration-style = "#6c7086 box";
      };

      line-numbers-left-style = "#6c7086";
      line-numbers-right-style = "#6c7086";
      line-numbers-minus-style = "#f38ba8";
      line-numbers-plus-style = "#a6e3a1";
      line-numbers-zero-style = "#6c7086";

      minus-style = "syntax #3b2534";
      minus-emph-style = "normal #6c3248";
      plus-style = "syntax #253b33";
      plus-emph-style = "normal #3e6b4f";
      blame-palette = "#313244 #45475a #585b70 #89b4fa";
    };
  };
}
