{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:
buildNpmPackage rec {
  pname = "ynab-mcp-server";
  version = "0.13.2";

  src = fetchFromGitHub {
    owner = "calebl";
    repo = "ynab-mcp-server";
    rev = version;
    hash = "sha256-iiP9AST6O/DMieCzPVTkyLxhUBAbwn9fuJR4svzQ3rQ=";
  };

  npmDepsHash = "sha256-CLIksQjFgp8kyK4CuN5tRNFJA6vSU5aPvdA1AZA9lsA=";
  nodejs = nodejs_22;

  meta = {
    description = "Open-source MCP server for YNAB";
    homepage = "https://github.com/calebl/ynab-mcp-server";
    license = lib.licenses.mit;
    mainProgram = "ynab-mcp-server";
  };
}
