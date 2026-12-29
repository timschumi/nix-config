{ inputs, lib, ... }: {
  options = {
    flake = {
      top = lib.mkOption {
        description = ''
          The top-level output of the flake
        '';
        type = lib.types.anything;
      };
    };
  };
}
