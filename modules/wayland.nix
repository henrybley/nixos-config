{
  flake.modules.nixos.wayland =
    { pkgs, ... }:
    {
      services.xserver.enable = false;
      services.dbus.enable = true;
      services.upower.enable = true;

      environment.sessionVariables = {
        OZONE_PLATFORM = "x11";
        WLR_NO_HARDWARE_CURSORS = "1";
        NIXOS_OZONE_WL = "1";
      };

      environment.systemPackages = with pkgs; [
        libnotify
        upower
        wl-mirror
        xdg-utils
        xwayland
      ];
    };
  flake.modules.homeManager.wayland =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        grim
        hyprlock
        qt6.qtwayland
        slurp
        waypipe
        wf-recorder
        wl-mirror
        wl-clipboard
        wlogout
        wtype
        ydotool
      ];
    };
}
