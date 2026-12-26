{
  pkgs,
  ...
}:
{
  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";

    plugins = with pkgs; [
      {
        plugin = tmuxPlugins.catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavour "mocha"
          set -g @catppuccin_window_tabs_enabled on
          set -g @catppuccin_date_time "%H:%M"
          # https://github.com/catppuccin/tmux/issues/53
          set -g @catppuccin_window_default_text "#W"
          set -g @catppuccin_window_current_text "#W"
          set -g @catppuccin_window_text "#W"
        '';
      }
      tmuxPlugins.better-mouse-mode
      tmuxPlugins.tmux-which-key
    ];

    extraConfig = ''
      set -ga terminal-overrides ",*:RGB"
      set -g mouse on
    '';
  };
}
