{
  flake.modules.nixos.thunar =
    { pkgs, ... }:
    {
      programs.thunar = {
        enable = true;
        plugins = with pkgs.xfce; [
          thunar-archive-plugin
          thunar-volman
        ];
      };

      services.udisks2.enable = true;
      services.gvfs.enable = true;
      services.tumbler.enable = true;

      environment.systemPackages = with pkgs; [ file-roller ];
    };
}
