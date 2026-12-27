{ pkgs, ... }:
{
  imports = [
    ../common
    ../features/cli
    ./home.nix
  ];

  
  features = {
    cli = {
      kitty.enable = true;
      fzf.enable = true;
      zsh.enable = true;
    };
  };

  wayland.windowManager.hyprland = {
    settings = {
      monitor = [ ",preferred,auto,auto" ];
    };
  };
}
