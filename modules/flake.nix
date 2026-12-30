{
  config,
  inputs,
  lib,
  ...
}:
{
  options = {
    flake = {
      perSystem = lib.mkOption {
        description = ''
          The per-system outputs of the flake
        '';

        # FIXME: Either of the following breaks:
        #type = lib.types.listOf (lib.types.functionTo (lib.types.attrsOf lib.types.anything));
        #type = lib.types.listOf lib.types.anything;
        type = lib.types.anything;
      };
      top = lib.mkOption {
        description = ''
          The top-level output of the flake
        '';
        type = lib.types.anything;
      };
    };
  };

  config = let
    inherit (builtins) head;
  in {
    flake.top = inputs.flake-utils.lib.eachSystem config.systems (head config.flake.perSystem);
  };
}
