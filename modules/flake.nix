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
        type = lib.types.listOf (lib.types.functionTo (lib.types.attrsOf lib.types.anything));
      };
      top = lib.mkOption {
        description = ''
          The top-level output of the flake
        '';
        type = lib.types.anything;
      };
    };
  };

  config =
    let
      inherit (builtins) listToAttrs map;
      inherit (lib) attrsToList concatMap recursiveUpdate;

      # Yields a list of { system = "x86_64-linux"; name = "formatter"; value = <value>; } entries from a single perSystem function.
      evaluateOnePerSystem =
        ps:
        concatMap (system: map (pse: { inherit system; } // pse) (attrsToList (ps system))) config.systems;
      # Yields the same, but for all given perSystem functions.
      evaluateMultiplePerSystem = concatMap evaluateOnePerSystem;
      # A merge of all given perSystem entries in the expected format.
      mergePerSystem = lib.foldl' (
        acc: x: recursiveUpdate acc { "${x.name}"."${x.system}" = x.value; }
      ) { };
    in
    {
      flake.top = mergePerSystem (evaluateMultiplePerSystem config.flake.perSystem);
    };
}
