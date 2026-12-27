{ pkgs, ... }:
{
  imports = [
    ../common
    ./home.nix
  ];


  wayland.windowManager.hyprland = {
    settings = {
      monitor = [ ",preferred,auto,auto" ];
    };
  };
}
