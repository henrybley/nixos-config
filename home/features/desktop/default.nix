{ inputs, pkgs, ... }:
{
  imports = [
    ./wayland.nix
    ./hyprland.nix
  ];

  home.packages = with pkgs; [
    inputs.duckshell.packages.${pkgs.system}.duckshell
  ];
}
