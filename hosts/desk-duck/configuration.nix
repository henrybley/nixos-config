{ pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "desk-duck";

  boot.kernelParams = [ "fbcon=rotate:2" ];
  boot.initrd.kernelModules = [ "amdgpu" ];
  hardware.graphics.extraPackages = [ pkgs.rocmPackages.clr.icd ];

  environment.systemPackages = with pkgs; [
    webkitgtk_4_1
    gtk3
    glib
    libsoup_3
  ];

  system.stateVersion = "25.05";
}
