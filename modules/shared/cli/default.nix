{
  pkgs,
  ...
}:
{
  imports = [
    ./eza.nix
    ./fastfetch.nix
    ./fzf.nix
    ./git.nix
    ./lazygit.nix
    ./opencode.nix
    ./tmux.nix
    ./vim.nix
    ./zsh.nix
  ];

  home.packages = with pkgs; [
    bat
    btop
    cowsay
    eza
    fd
    mullvad
    nixfmt
    ripgrep
    wget
    zsh
  ];

  xdg.enable = true;

  programs = {
    gh.enable = true;
    home-manager.enable = true;
    bat = {
      enable = true;
      config.theme = "Catppuccin Mocha";
    };
    btop = {
      enable = true;
      settings.color_theme = "catppuccin_mocha";
      themes.catppuccin_mocha = ''
        theme[main_bg]="#1e1e2e"
        theme[main_fg]="#cdd6f4"
        theme[title]="#cdd6f4"
        theme[hi_fg]="#89b4fa"
        theme[selected_bg]="#45475a"
        theme[selected_fg]="#cdd6f4"
        theme[inactive_fg]="#6c7086"
        theme[graph_text]="#89b4fa"
        theme[meter_bg]="#45475a"
        theme[proc_misc]="#cba6f7"
        theme[cpu_box]="#cba6f7"
        theme[mem_box]="#a6e3a1"
        theme[net_box]="#f38ba8"
        theme[proc_box]="#fab387"
        theme[div_line]="#6c7086"
        theme[temp_start]="#a6e3a1"
        theme[temp_mid]="#f9e2af"
        theme[temp_end]="#f38ba8"
        theme[cpu_start]="#a6e3a1"
        theme[cpu_mid]="#f9e2af"
        theme[cpu_end]="#f38ba8"
        theme[free_start]="#a6e3a1"
        theme[free_mid]="#f9e2af"
        theme[free_end]="#f38ba8"
        theme[cached_start]="#89dceb"
        theme[cached_mid]="#89b4fa"
        theme[cached_end]="#b4befe"
        theme[available_start]="#fab387"
        theme[available_mid]="#f9e2af"
        theme[available_end]="#a6e3a1"
        theme[used_start]="#94e2d5"
        theme[used_mid]="#89b4fa"
        theme[used_end]="#cba6f7"
        theme[download_start]="#89b4fa"
        theme[download_mid]="#cba6f7"
        theme[download_end]="#f5c2e7"
        theme[upload_start]="#a6e3a1"
        theme[upload_mid]="#f9e2af"
        theme[upload_end]="#fab387"
        theme[process_start]="#94e2d5"
        theme[process_mid]="#89b4fa"
        theme[process_end]="#cba6f7"
      '';
    };
    ripgrep.enable = true;

    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };
  };
}
