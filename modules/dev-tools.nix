{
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
