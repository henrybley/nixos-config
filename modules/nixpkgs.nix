{ inputs, ... }:
let
  # Keep this order: later overlays see the result of earlier ones.
  overlays = [
    inputs.self.overlays.additions
    inputs.self.overlays.modifications
    inputs.self.overlays.stable-packages
  ];
in
{
  flake.modules.nixos.nixpkgs = {
    nixpkgs = {
      inherit overlays;
      config.allowUnfree = true;
    };
  };

  # Needed as well: without home-manager.useGlobalPkgs, Home Manager
  # builds its own pkgs.
  flake.modules.homeManager.nixpkgs = {
    nixpkgs = {
      inherit overlays;
      config = {
        allowUnfree = true;
        # Workaround for https://github.com/nix-community/home-manager/issues/2942
        allowUnfreePredicate = _: true;
      };
    };
  };
}
