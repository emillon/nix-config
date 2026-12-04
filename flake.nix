{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { self
    , flake-utils
    , home-manager
    , nixpkgs
    }:
    let
      pkgsFor = system: import nixpkgs {
        inherit system;
        overlays = [ (import ./overlay.nix) ];
        config.allowUnfree = true;
      };
      homeConfigurations =
        (import ./home.nix) { inherit home-manager pkgsFor; };
    in
    flake-utils.lib.eachDefaultSystem
      (system:
      let
        pkgs = pkgsFor system;
        inherit (pkgs) lib;
      in
      {
        formatter = pkgs.nixpkgs-fmt;
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.just
            pkgs.prek
          ];
        };
        checks = lib.mapAttrs (_: cfg: cfg.activationPackage) (
          lib.filterAttrs (_: cfg: cfg.pkgs.stdenv.hostPlatform.system == system) homeConfigurations
        );
      })
    // {
      homeManagerModules = {
        common = import ./modules/common;
        dev = import ./modules/dev;
        ocaml = import ./modules/ocaml;
      };

      inherit homeConfigurations;
    };
}
