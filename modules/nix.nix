{ inputs, ... }:
{
  flake.modules.nixos.nix =
    { lib, ... }:
    {
      nix = {
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          # Users that are allowed to use the flake command
          trusted-users = [
            "root"
            "ducky"
          ];
        };
        gc = {
          automatic = true;
          options = "--delete-older-than 30d";
        };
        optimise.automatic = true;
        registry = lib.mapAttrs (_: flake: { inherit flake; }) (
          lib.filterAttrs (_: lib.isType "flake") (
            removeAttrs inputs [
              "flake-parts"
              "import-tree"
            ]
          )
        );
        nixPath = [ "/etc/nix/path" ];
      };
    };

  flake.modules.homeManager.nix =
    { lib, pkgs, ... }:
    {
      nix = {
        package = lib.mkDefault pkgs.nix;
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          warn-dirty = false;
        };
      };
    };
}
