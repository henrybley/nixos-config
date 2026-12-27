{
  flake.modules.nixos.graphics =
    { pkgs, ... }:
    {
      hardware.graphics = {
        enable = true;
        enable32Bit = true; # for Steam and games
        extraPackages = with pkgs; [
          vulkan-tools
          vulkan-validation-layers
        ];
      };

      environment.systemPackages = with pkgs; [
        clinfo
        vulkan-tools
        vulkan-validation-layers
      ];
    };
}
