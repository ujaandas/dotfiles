{ ... }: {
  imports = [
    ../shared/system.nix
    ./homebrew.nix
    ./system.nix
  ];
}
