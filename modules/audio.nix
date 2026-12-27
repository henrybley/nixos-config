{
  flake.modules.nixos.audio =
    { pkgs, ... }:
    {
      security.rtkit.enable = true;

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      environment.systemPackages = with pkgs; [
        easyeffects
        pavucontrol
        pipewire.jack # pw-jack, for JACK programs
      ];
    };
}
