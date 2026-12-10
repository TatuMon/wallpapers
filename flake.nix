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

          src = ./images;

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
