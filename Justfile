# Show available recipes
default:
    @just --list

# Format all Nix files in the repository
format:
    treefmt --walk git

# Run static analysis and linting
lint:
    statix check

# Validate flake syntax, inputs, and outputs
check:
    nix flake check --all-systems

# Run all verification checks
test: check lint

# Update flake.lock dependencies
update:
    nix flake update