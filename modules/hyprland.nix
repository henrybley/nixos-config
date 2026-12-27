{
  flake.modules.nixos.hyprland =
    { pkgs, ... }:
    {
      programs.hyprland = {
        enable = true;
        withUWSM = true;
      };

      xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        config.hyprland.default = [
          "hyprland"
          "gtk"
        ];
      };
    };

  flake.modules.homeManager.hyprland =
    { config, ... }:
    {
      home.sessionVariables = {
        XDG_SESSION_DESKTOP = "hyprland";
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
    };
}
