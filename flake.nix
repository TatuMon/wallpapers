{
  description = "My collection of wallpapers";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      flake-utils,
      nixpkgs,
      ...
    }:
    with flake-utils.lib;
    eachSystem allSystems (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        wallpapers = pkgs.stdenv.mkDerivation {
          name = "tatumon-wallpapers";

          src = pkgs.fetchFromGitHub {
            owner = "TatuMon";
            repo = "wallpapers";
            rev = "58333b0a3a3d410c8112f3cb5542bbe7ddadcf55";
            sha256 = "sha256-3XRJvnbrfjEqaaMb4m+EM5FX5AXMSPLuclYXHtGEsaE=";
          };

          dontBuild = true;

          installPhase = ''
            mkdir -p "$out"
            cp -r . "$out/"
          '';
        };
      in
      {
        packages.default = wallpapers;
      }
    );
}
