{ inputs, lib, ... }: {
  options = {
    systems = lib.mkOption {
      description = ''
        The list of systems supported by the flake.
      '';
      type = lib.types.listOf lib.types.str;
    };
  };

  config = {
    systems = import ../flake.systems.nix;
  };
}
