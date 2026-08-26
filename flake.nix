{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };
  outputs =
    inputs@{
      self,
      nixpkgs,
      flake-parts,
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      # Internal modules
      imports = [ ];
      # Define our possible machine configs
      systems = [
        "x86_64-linux" # WSL, Home PC
        "aarch64-darwin" # Macbook
      ];

      # System-dependent attributes
      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        {
          devShells.default = pkgs.mkShell {
            nativeBuildInputs = with pkgs; [
              just
              nixfmt-tree
              statix
            ];
          };
        };

      # System-independent attributes
      flake = { };
    };
}
