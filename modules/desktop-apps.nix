{
  flake.modules.nixos.desktop-apps =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        cava
        feh
        feishin
        filezilla
        gnumeric
        qalculate-gtk
        thunderbird
        vlc
      ];
    };
}
