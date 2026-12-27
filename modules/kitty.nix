{
  flake.modules.homeManager.kitty =
    { lib, ... }:
    {
      programs.kitty = lib.mkForce {
        enable = true;
      };
    };
}
