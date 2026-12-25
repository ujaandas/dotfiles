{
  description = "Nix-first dotfiles";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      darwin,
      wsl,
      ...
    }:
    let
      username = "ooj";
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
      ];

      forEachSystem = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      specialArgs = inputs // {
        inherit username;
      };
    in
    {
      darwinConfigurations.macbook = darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        inherit specialArgs;
        modules = [
          home-manager.darwinModules.home-manager
          ./hosts/macbook
        ];
      };

      nixosConfigurations.wsl = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        inherit specialArgs;
        modules = [
          wsl.nixosModules.default
          home-manager.nixosModules.home-manager
          ./hosts/wsl
        ];
      };

      homeManagerModules =
        let
          directoryModules =
            dir:
            nixpkgs.lib.mapAttrs'
              (name: _: nixpkgs.lib.nameValuePair (nixpkgs.lib.removeSuffix ".nix" name) (dir + "/${name}"))
              (
                nixpkgs.lib.filterAttrs (
                  name: type: type == "regular" && nixpkgs.lib.hasSuffix ".nix" name && name != "default.nix"
                ) (builtins.readDir dir)
              );
        in
        {
          default = ./modules/shared/cli;
          gui = ./modules/shared/gui;
          all = ./modules/shared;
        }
        // directoryModules ./modules/shared/cli
        // directoryModules ./modules/shared/gui;

      nixosModules = {
        default = ./modules/nixos;
        common = ./modules/common.nix;
      };

      darwinModules = {
        default = ./modules/darwin;
        common = ./modules/common.nix;
        system = ./modules/darwin/system.nix;
        homebrew = ./modules/darwin/homebrew.nix;
      };

      devShells = forEachSystem (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            just
            nh
            nixfmt-tree
            statix
          ];
        };
      });

      formatter = forEachSystem (pkgs: pkgs.nixfmt-tree);
    };
}
