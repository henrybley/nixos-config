{ config, lib, ... }:
with lib;
let
  cfg = config.features.desktop.hyprland;
in
{
  options.features.desktop.hyprland.enable = mkEnableOption "hyprland config";

  config = mkIf cfg.enable {
    home.sessionVariables = {
      XDG_SESSION_DESKTOP = "hyprland";
    };

    wayland.windowManager.hyprland = {
      enable = true;
      systemd.enable = false; # UWSM handles the session targets
      package = null; # NixOS-level programs.hyprland provides the package
      portalPackage = null;
    };

    services.hyprpaper = {
      enable = true;
      settings = {
        ipc = "on";
        splash = false;

        wallpaper = [
          {
            monitor = "HDMI-A-1";
            path = "${config.home.homeDirectory}/Pictures/backgrounds/horizontal.jpg";
          }
          {
            monitor = "DP-1";
            path = "${config.home.homeDirectory}/Pictures/backgrounds/horizontal.jpg";
          }
        ];
      };
    };

    programs.quickshell = {
      enable = true;
      systemd.enable = true; # runs quickshell as a user service
      configs.default = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/duckshell";
      activeConfig = "default";
    };

    # programs.zsh.profileExtra = ''
    #   if [[ -z $DISPLAY ]] && [[ $(tty) = /dev/tty1 ]]; then
    #     exec start-hyprland
    #   fi
    # '';
  };
}
