{ pkgs, ... }:
{
  imports = [
    ./home.nix
  ];


  wayland.windowManager.hyprland = {
    settings = {
      monitor = [ ",preferred,auto,auto" ];
    };
  };
}
