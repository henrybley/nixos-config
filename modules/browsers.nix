{
  flake.modules.nixos.browsers =
    { pkgs, ... }:
    {
      programs.firefox.enable = true;

      environment.systemPackages = with pkgs; [
        brave
        google-chrome
      ];
    };
}
