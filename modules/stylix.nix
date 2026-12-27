{ inputs, ... }:
{
  flake.modules.nixos.stylix =
    { pkgs, ... }:
    {
      imports = [ inputs.stylix.nixosModules.stylix ];

      stylix = {
        enable = true;
        autoEnable = true;
        base16Scheme = "${pkgs.base16-schemes}/share/themes/onedark-dark.yaml";
        cursor = {
          package = pkgs.material-cursors;
          name = "material_cursors";
          size = 24;
        };
        fonts = {
          sansSerif = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMono Nerd Font Mono";
          };
          serif = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMono Nerd Font Mono";
          };
          sizes = {
            applications = 10;
            terminal = 13;
            desktop = 10;
            popups = 10;
          };
        };
      };
    };
  # Don't import stylix's Home Manager module here: its NixOS module already
  # adds it for every user.
  flake.modules.homeManager.stylix =
    { pkgs, ... }:
    {
      stylix = {
        enable = true;
        autoEnable = true;
        polarity = "dark";

        iconTheme = {
          enable = true;
          package = pkgs.reversal-icon-theme;
          light = "Reversal";
          dark = "Reversal";
        };
        base16Scheme = ../themes/grey-duck.yaml;
        cursor = {
          package = pkgs.material-cursors;
          name = "material_light_cursors";
          size = 16;
        };
        fonts = {
          sansSerif = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMono Nerd Font Mono";
          };
          serif = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMono Nerd Font Mono";
          };
          sizes = {
            terminal = 9;
          };
        };
      };
    };
}
