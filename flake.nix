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

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      darwin,
      wsl,
      zen-browser,
      agenix,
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
          agenix.darwinModules.default
          { home-manager.sharedModules = [ zen-browser.homeModules.beta ]; }
          ./hosts/macbook
        ];
      };

      nixosConfigurations.wsl = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        inherit specialArgs;
        modules = [
          wsl.nixosModules.default
          home-manager.nixosModules.home-manager
          agenix.nixosModules.default
          ./hosts/wsl
        ];
      };

      homeManagerModules = {
        default = ./modules/shared/cli;
        gui = ./modules/shared/gui;
        all = ./modules/shared;
        zsh = ./modules/shared/cli/zsh.nix;
        eza = ./modules/shared/cli/eza.nix;
        fastfetch = ./modules/shared/cli/fastfetch.nix;
        fzf = ./modules/shared/cli/fzf.nix;
        git = ./modules/shared/cli/git.nix;
        lazygit = ./modules/shared/cli/lazygit.nix;
        opencode = ./modules/shared/cli/opencode.nix;
        tmux = ./modules/shared/cli/tmux.nix;
        vim = ./modules/shared/cli/vim.nix;
        kitty = ./modules/shared/gui/kitty.nix;
        zen = ./modules/shared/gui/zen.nix;
        discord = ./modules/shared/gui/discord.nix;
      };

      nixosModules = {
        default = ./modules/nixos;
        common = ./modules/common.nix;
      };

      darwinModules = {
        default = ./modules/darwin;
        common = ./modules/common.nix;
        mullvad = ./modules/darwin/mullvad.nix;
        system = ./modules/darwin/system.nix;
      };

      devShells = forEachSystem (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            age
            agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
            deadnix
            gh
            git
            just
            nh
            nix-output-monitor
            nix-tree
            nixfmt-tree
            statix
          ];
        };
      });

      formatter = forEachSystem (pkgs: pkgs.nixfmt-tree);
    };
}
