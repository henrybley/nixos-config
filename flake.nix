{
  description = ''
    Nixos Config
  '';
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-bleeding.url = "github:NixOS/nixpkgs/master";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    import-tree.url = "github:vic/import-tree";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    musnix.url = "github:musnix/musnix";
    nvim-config = {
      url = "git+https://github.com/henrybley/nvim.git";
      flake = false;
    };
    duckshell = {
      #url = "git+https://github.com/henrybley/duckshell.git";
      url = "git+file:/home/ducky/.config/duckshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    duck-context.url = "git+file:///home/ducky/projects/duck-context";
  };
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
