{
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
    nixd
    nixfmt
    ripgrep
    wget
    zsh
  ];
}
