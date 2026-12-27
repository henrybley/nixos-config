{
  flake.modules.homeManager.intellij =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        intellij-idea
      ];
    };
}
