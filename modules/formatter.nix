{ inputs, ... }: {
  # TODO: We could probably cook our own eachDefaultSystem?
  config.flake.top = inputs.flake-utils.lib.eachDefaultSystem (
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
  );
}
