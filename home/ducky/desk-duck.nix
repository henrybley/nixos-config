{ pkgs, ... }:
{
  imports = [
    ../common
    ../features/cli
    ../features/develop
    ../features/desktop
    ../features/streaming
    ../features/misc
    ./home.nix
  ];

  
  features = {
    cli = {
      kitty.enable = true;
      fzf.enable = true;
      zsh.enable = true;
    };
    desktop = {
      wayland.enable = true;
      hyprland.enable = true;
    };
    misc = {
      rclone.enable = true;
    };
    streaming = {
      enable = true;
    };
  };

  wayland.windowManager.hyprland = {
    settings = {
      monitor = [ ",preferred,auto,auto" ];
    };
  };
}
