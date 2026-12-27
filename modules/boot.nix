{
  flake.modules.nixos.boot =
    { lib, pkgs, ... }:
    {
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      # mkDefault, so that a host can choose another kernel
      boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    };
}
