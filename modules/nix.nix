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

      systemd.services.nix-gc.serviceConfig = {
        Nice = 19;
        IOSchedulingClass = "idle";
        CPUSchedulingPolicy = "idle";
      };
    };

  flake.modules.homeManager.nix = {
    nix = {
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
