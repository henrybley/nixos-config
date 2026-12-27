{ pkgs, ... }:
{
  imports = [
    ../common
    ../features/cli
    ./home.nix
  ];


  wayland.windowManager.hyprland = {
    settings = {
      monitor = [ ",preferred,auto,auto" ];
    };
  };
}
