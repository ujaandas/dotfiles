set positional-arguments

# Show available recipes
default:
    @just --list

# Format all Nix files in the repository
format:
    treefmt --walk git

# Run static analysis and linting
lint:
    statix check
    deadnix --fail .

# Validate flake syntax, inputs, and outputs
check:
    nix flake check --all-systems

# Run all verification checks
test: check lint

# Update flake.lock dependencies
update:
    nix flake update

# Switch the current host to a flake host configuration
switch host:
    #!/usr/bin/env bash
    set -euo pipefail
    case "$(uname -s)" in
      Darwin) exec nh darwin switch ".#$1" ;;
      Linux)  exec nh os switch ".#$1" ;;
      *) echo "unsupported OS: $(uname -s)" >&2; exit 1 ;;
    esac

# Clean old Nix generations and garbage
clean:
    nh clean all
