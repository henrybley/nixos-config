{
  flake.modules.nixos.creative =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        blender
        darktable
        ffmpeg
        gimp3-with-plugins
        inkscape
      ];
    };
}
