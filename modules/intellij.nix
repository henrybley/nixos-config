{
  flake.modules.homeManager.intellij =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        jetbrains.idea
      ];
    };
}
