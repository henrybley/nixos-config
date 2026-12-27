{
  flake.modules.homeManager.fonts =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        font-manager
        nerd-fonts.jetbrains-mono
        inter-nerdfont
        nerd-fonts.heavy-data
      ];
    };
}
