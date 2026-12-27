{ inputs, ... }:
{
  flake.modules.nixos.dev-tools =
    { pkgs, ... }:
    {
      # Runs prebuilt binaries that expect a normal Linux layout
      programs.nix-ld.enable = true;

      environment.systemPackages = with pkgs; [
        dbeaver-bin
        devenv
        direnv
        git
        inputs.duck-context.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
  flake.modules.homeManager.dev-tools =
    { pkgs, ... }:
    {
      programs = {
        direnv = {
          enable = true;
          enableBashIntegration = true; # see note on other shells below
          nix-direnv.enable = true;
        };

        zsh.enable = true;
      };

      home.packages = with pkgs; [
        bruno
        bruno-cli
        mprocs
        tabiew
        tree-sitter
        gcc
        gnutar
        curl
        lua-language-server
        nil
        nixfmt-rfc-style
        rainfrog
      ];
    };
}
