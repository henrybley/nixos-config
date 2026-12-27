{ inputs, ... }:
{
  flake.modules.homeManager.duckshell = {
    imports = [ inputs.duckshell.homeManagerModules.default ];
  };
}
