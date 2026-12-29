_: {
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;

    defaultCommand = "fd --type f";
    defaultOptions = [
      "--height=40%"
      "--layout=reverse"
      "--border"
      "--info=inline"
    ];

    colors = {
      bg = "#1e1e2e";
      "bg+" = "#313244";
      fg = "#cdd6f4";
      "fg+" = "#cdd6f4";
      hl = "#f38ba8";
      "hl+" = "#f38ba8";
      header = "#f38ba8";
      info = "#cba6f7";
      pointer = "#f5e0dc";
      marker = "#f5e0dc";
      prompt = "#cba6f7";
      spinner = "#f5e0dc";
      "selected-bg" = "#45475a";
      border = "#6c7086";
      label = "#89b4fa";
      query = "#cdd6f4";
    };

    fileWidget = {
      command = "fd --type f";
      options = [
        "--preview"
        "bat --style=numbers --color=always --line-range=:500 {}"
      ];
    };

    changeDirWidget.command = "fd --type d";
  };
}
