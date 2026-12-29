{
  inputs = {
    flake-utils = {
      url = "github:numtide/flake-utils";
    };

    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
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
