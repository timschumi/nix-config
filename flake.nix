{
  inputs = {
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs = {
        systems.follows = "systems";
      };
    };

    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    systems = {
      url = "path:./flake.systems.nix";
      flake = false;
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs =
    {
      nixpkgs,
      ...
    }@inputs:
    (nixpkgs.lib.evalModules {
      modules = [
        ./modules
      ];
      specialArgs = {
        inherit inputs;
      };
    }).config.flake.top;
}
