{
  config,
  pkgs,
  ...
}:
{
  imports = [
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
    nixfmt
    ripgrep
    wget
    zsh
  ];

  xdg.enable = true;

  programs = {
    home-manager.enable = true;
    eza.enable = true;
    bat.enable = true;
    btop.enable = true;
    ripgrep.enable = true;

    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    nh = {
      enable = true;
      flake = "${config.home.homeDirectory}/Dev/Dotfiles";
    };

    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };
  };
}
