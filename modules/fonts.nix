{
  flake.modules.nixos.fonts =
    { pkgs, ... }:
    {
      fonts.packages = with pkgs; [
        material-symbols
      ];
    };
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
