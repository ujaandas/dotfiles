{
  lib,
  pkgs,
  ...
}:
{
  programs.zsh = {
    enable = true;

    autocd = true;
    enableCompletion = true;
    autosuggestion = {
      enable = true;
      highlight = "fg=#6c7086";
    };

    syntaxHighlighting = {
      enable = true;
      styles = {
        comment = "fg=#6c7086";
        default = "fg=#cdd6f4";
        unknown-token = "fg=#f38ba8";
        reserved-word = "fg=#cba6f7";
        alias = "fg=#fab387";
        builtin = "fg=#f38ba8";
        function = "fg=#89b4fa";
        command = "fg=#a6e3a1";
        precommand = "fg=#89b4fa";
        hashed-command = "fg=#a6e3a1";
        path = "fg=#94e2d5";
        path_prefix = "fg=#94e2d5";
        globbing = "fg=#b4befe";
        history-expansion = "fg=#cba6f7";
        single-hyphen-option = "fg=#89b4fa";
        double-hyphen-option = "fg=#89b4fa";
        back-quoted-argument = "fg=#f9e2af";
        single-quoted-argument = "fg=#a6e3a1";
        double-quoted-argument = "fg=#a6e3a1";
        dollar-quoted-argument = "fg=#f9e2af";
        dollar-double-quoted-argument = "fg=#f9e2af";
        back-double-quoted-argument = "fg=#f9e2af";
        back-dollar-quoted-argument = "fg=#f9e2af";
        assign = "fg=#89b4fa";
        redirection = "fg=#f38ba8";
        exec-descriptor = "fg=#f38ba8";
        backslash-escape = "fg=#f9e2af";
        arg = "fg=#cdd6f4";
      };
    };

    plugins = [
      {
        name = "fzf-tab";
        src = pkgs.zsh-fzf-tab;
        file = "share/fzf-tab/fzf-tab.plugin.zsh";
      }
    ];

    history = {
      size = 10000;
      save = 10000;
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
      extended = true;
    };

    shellAliases = {
      ls = "eza --icons=always $@";
      ll = "eza -l";
      la = "eza -la";
      lso = "ls";

      bat = "bat --paging=never";

      top = "btop";
      topo = "top";

      cd = "z";
      cdo = "cd";
    };

    initContent = lib.mkBefore ''
      export EDITOR=vim
      eval "$(zoxide init zsh)"
      eval "$(direnv hook zsh)"
    '';
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = true;
      scan_timeout = 10;
      command_timeout = 100;
      format = "$directory$git_branch$git_status$cmd_duration\n$character";
      right_format = "$time";
      palette = "catppuccin_mocha";

      palettes.catppuccin_mocha = {
        blue = "#89b4fa";
        lavender = "#b4befe";
        red = "#f38ba8";
        yellow = "#f9e2af";
        subtext0 = "#a6adc8";
      };

      directory = {
        style = "bold fg:blue";
        truncation_length = 4;
        truncate_to_repo = false;
      };

      git_branch = {
        style = "fg:subtext0";
        format = " [$branch]($style)";
      };

      git_status = {
        style = "fg:subtext0";
        format = " [$all_status$ahead_behind]($style)";
        ignore_submodules = true;
        ahead = "⇡";
        behind = "⇣";
        diverged = "⇣⇡";
        untracked = "*";
        modified = "*";
        staged = "*";
        renamed = "*";
        deleted = "*";
      };

      cmd_duration = {
        min_time = 5000;
        show_milliseconds = false;
        style = "fg:yellow";
        format = "[$duration]($style) ";
      };

      time = {
        disabled = false;
        time_format = "%I:%M:%S %p";
        style = "fg:subtext0";
        format = "[$time]($style)";
      };

      character = {
        success_symbol = "[❯](bold fg:lavender)";
        error_symbol = "[❯](bold fg:red)";
        vimcmd_symbol = "[❮](bold fg:lavender)";
      };

      transient_prompt = {
        format = "[❯ ](bold fg:lavender)";
      };
    };
  };
}
