{ pkgs, ... }:
{
  imports = [
    ../common
    ../features/cli
    ../features/develop
    ../features/desktop
    ./home.nix
  ];

  
  features = {
    cli = {
      kitty.enable = true;
      fzf.enable = true;
      zsh.enable = true;
    };
    desktop = {
      hyprland.enable = true;
    };
  };

  wayland.windowManager.hyprland = {
    settings = {
      monitor = [ ",preferred,auto,auto" ];
    };
  };
}
