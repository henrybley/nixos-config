{ inputs, ... }:
{
  # Provides flake.modules.<class>.<name>, used from step 3 on
  imports = [ inputs.flake-parts.flakeModules.modules ];

  systems = [ "x86_64-linux" ];
}
