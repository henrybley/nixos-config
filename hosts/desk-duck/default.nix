{
  # Not alphabetical on purpose: this keeps the current package order.
  imports = [
    ./configuration.nix
    ../common/extraServices/music-production.nix
  ];

  extraServices.music-production.enable = true;
}
