# Common configuration for all hosts
{
  pkgs,
  lib,
  inputs,
  outputs,
  ...
}:
{
  imports = [
    ./users
    ./extraServices
  ];
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  users.defaultUserShell = pkgs.zsh;
}
