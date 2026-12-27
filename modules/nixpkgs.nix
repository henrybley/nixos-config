{ inputs, ... }:
{
  # Home Manager uses these packages too, through home-manager.useGlobalPkgs.
  flake.modules.nixos.nixpkgs = {
    nixpkgs = {
      # Keep this order: later overlays see the result of earlier ones.
      overlays = [
        inputs.self.overlays.additions
        inputs.self.overlays.modifications
        inputs.self.overlays.stable-packages
      ];
      config.allowUnfree = true;
    };
  };
}
