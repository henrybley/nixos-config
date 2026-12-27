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
}
