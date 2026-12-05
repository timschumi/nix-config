{
  role,
  user,
  ...
}@presets:
{
  config,
  inputs,
  pkgs,
  ...
}:
let
  inherit (builtins) elem;
  inherit (inputs.nixpkgs.lib) mkIf;
in
{
  config = mkIf (elem role config.extra.user."${user}".roles) {
    home-manager.users."${user}" = {
      home.packages = with pkgs; [
        jetbrains.clion
        clang
        clang-tools
        pkg-config
      ];
    };

    # FIXME: Remove.
    nixpkgs.config.permittedInsecurePackages = [
      "clion-2026.2.4.1"
    ];
  };
}
