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

  home.packages = import ../../../lib/cli-packages.nix pkgs;
}
