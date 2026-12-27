{ inputs, ... }:
{
  flake.modules.homeManager.duckshell =
    { config, pkgs, ... }:
    {
      imports = [ inputs.duckshell.homeManagerModules.default ];
      home.packages = [
        inputs.duckshell.packages.${pkgs.system}.duckshell
      ];

      programs.quickshell = {
        enable = true;
        systemd.enable = true; # runs quickshell as a user service
        configs.default = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/duckshell";
        activeConfig = "default";
      };
    };
}
