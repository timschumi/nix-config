{ inputs, ... }: {
  config.flake.perSystem = [
    (
      system:
      let
        pkgs = inputs.nixpkgs.legacyPackages.${system};
        treefmt = inputs.treefmt-nix.lib.evalModule pkgs {
          projectRootFile = "flake.nix";
          programs = {
            nixfmt.enable = true;
          };
        };
      in
      {
        formatter = treefmt.config.build.wrapper;
        checks = {
          formatting = treefmt.config.build.check inputs.self;
        };
      }
    )
  ];
}
