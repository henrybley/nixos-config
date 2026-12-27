{ inputs, pkgs, ... }:
{
  imports = [
    ./hyprland.nix
  ];

  home.packages = with pkgs; [
    inputs.duckshell.packages.${pkgs.system}.duckshell
  ];
}
