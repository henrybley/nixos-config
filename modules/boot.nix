{
  flake.modules.nixos.boot =
    { lib, pkgs, ... }:
    {
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      # mkDefault, so that musnix can choose its own kernel
      boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    };
}
