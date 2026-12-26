# dotfiles

Nix-first configuration for my `macbook` (nix-darwin) and `wsl` (NixOS-WSL) hosts, plus reusable Home Manager, NixOS, and Darwin modules for other machines.

## Layout

- `modules/common.nix` — shared OS-level Nix settings, fonts, and `nh clean` schedule
- `modules/shared/cli/` — Home Manager CLI tools/configs, auto-imported for every host
- `modules/shared/gui/` — opt-in GUI modules, imported explicitly per host
- `modules/darwin/` — macOS system settings, user, JankyBorders, and Mullvad daemon
- `modules/nixos/` — generic NixOS baseline
- `hosts/` — host entrypoints (`macbook`, `wsl`)
- `flake.nix` — host outputs plus reusable module exports

## Commands

Run inside the repo (the dev shell provides `just`, `nh`, formatters, and linters):

| Command | Purpose |
|---|---|
| `just` | List recipes |
| `just switch <host>` | Switch local machine to a host (`macbook`, `wsl`) |
| `just check` | Validate flake syntax/inputs/outputs |
| `just lint` | Run `statix` + `deadnix` |
| `just format` | Format Nix files |
| `just test` | Run `check` + `lint` |
| `just update` | Update `flake.lock` |
| `just clean` | Run `nh clean all` |

## Fresh machine

### macOS

1. Install Nix.
2. Clone the repo anywhere and enter the dev shell:

   ```sh
   git clone git@github.com:ujaandas/dotfiles.git ~/Dev/Dotfiles
   cd ~/Dev/Dotfiles
   direnv allow          # or: nix develop
   ```

3. Switch:

   ```sh
   just switch macbook
   # without direnv/just:
   nix run nixpkgs#nh -- darwin switch .#macbook
   ```

### WSL

1. Install Nix.
2. Clone the repo and enter the dev shell (`direnv allow` or `nix develop`).
3. Switch:

   ```sh
   just switch wsl
   # without direnv/just:
   nix run nixpkgs#nh -- os switch .#wsl
   ```

### Fresh NixOS

The only NixOS host currently defined is `wsl` (NixOS-WSL). For a bare-metal or desktop NixOS install:

1. Add `hosts/<name>/default.nix` importing `modules/nixos`, `modules/shared/cli`, selected `modules/shared/gui/*` modules, and Home Manager.
2. Wire `nixosConfigurations.<name>` in `flake.nix` and set `username` in the host/specialArgs.
3. From the NixOS ISO: `nixos-install --flake .#<name>`; after boot: `just switch <name>`.

### Ubuntu / non-NixOS

Use the flake as an input to a standalone Home Manager configuration:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dotfiles = {
      url = "github:ujaandas/dotfiles";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, dotfiles, ... }: {
    homeConfigurations.you = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      modules = [
        dotfiles.homeManagerModules.default
        {
          home = {
            username = "you";
            homeDirectory = "/home/you";
            stateVersion = "26.11";
          };
        }
      ];
    };
  };
}
```

Then `nh home switch .#you` or `home-manager switch --flake .#you`.

## Reusing modules

Flake exports:

- `homeManagerModules.default` — all shared CLI tools/configs; also granular `zsh`, `eza`, `fastfetch`, `fzf`, `git`, `lazygit`, `opencode`, `tmux`, `vim`, `kitty`, `firefox`, `discord`, plus `gui` and `all`.
- `nixosModules.default` — generic NixOS baseline; `common` for only OS-level shared settings.
- `darwinModules.default` — Darwin baseline; `common`, `system`, `borders`, `mullvad` for granular use.
- `devShells` and `formatter`.

For `nixosModules` / `darwinModules`, pass `username` via `specialArgs`:

```nix
specialArgs = { username = "you"; };
```

`darwinModules.default` also expects `home-manager.darwinModules.home-manager` to be imported. Prefer `git+https://…` / `github:…` inputs over local `path:` inputs when stable lock hashes matter.

## Adding a program

- **CLI:** add `modules/shared/cli/<name>.nix`, import it in `modules/shared/cli/default.nix`, or add the package to `home.packages` there.
- **GUI (opt-in):** add `modules/shared/gui/<name>.nix` and import it from the hosts that should have it.
- Add a granular `homeManagerModules` entry in `flake.nix` if the module should be directly selectable by consumers.

## Notes

- Packages are free-software-only, except `discord-phoenix` on macbook. `mullvad` CLI/daemon is included, with the NixOS service and macOS launchd daemon enabled automatically.
- Firefox keeps right-side vertical tabs, tab groups, session restore, and a pinned uBlock Origin; pinned tabs, saved groups, and Sync/Backup are one-time profile state (`about:profiles`).
- `nh` gets `NH_FLAKE` from `.envrc`; hostnames match flake outputs so `nh darwin switch` / `nh os switch` can infer the host.
- CI runs flake evaluation, lint, format check, and host evaluation on pull requests and pushes to `main`; pushes to `main` and manual dispatches also build both host toplevels on Linux and macOS.
