_: {
  programs.fastfetch = {
    enable = true;

    settings = {
      logo = {
        type = "small";
        padding = {
          left = 1;
          right = 2;
        };
      };

      display = {
        separator = "  ";
        color = {
          keys = "#89b4fa";
          title = "#89b4fa";
          separator = "#6c7086";
        };
      };

      modules = [
        "title"
        "separator"
        {
          type = "os";
          key = "OS";
        }
        {
          type = "kernel";
          key = "Kernel";
        }
        {
          type = "uptime";
          key = "Uptime";
        }
        {
          type = "packages";
          key = "Packages";
        }
        {
          type = "shell";
          key = "Shell";
        }
        {
          type = "terminal";
          key = "Terminal";
        }
        {
          type = "wm";
          key = "WM";
        }
        {
          type = "cpu";
          key = "CPU";
        }
        {
          type = "gpu";
          key = "GPU";
        }
        {
          type = "memory";
          key = "Memory";
        }
        {
          type = "localip";
          key = "Local IP";
        }
        "break"
        "colors"
      ];
    };
  };
}
