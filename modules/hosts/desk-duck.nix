{ config, inputs, ... }:
let
  inherit (inputs.self) outputs;
in
{
  flake.nixosConfigurations.desk-duck = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs outputs; };
    modules = [
      ../../hosts/desk-duck
      config.flake.modules.nixos.bluetooth
      config.flake.modules.nixos.ducky
      config.flake.modules.nixos.gaming
      config.flake.modules.nixos.nix
      config.flake.modules.nixos.nixpkgs
      config.flake.modules.nixos.podman
      config.flake.modules.nixos.printing
      config.flake.modules.nixos.streaming
      config.flake.modules.nixos.virtualisation
      config.flake.modules.nixos.zsh
      inputs.stylix.nixosModules.stylix
      inputs.musnix.nixosModules.musnix
      inputs.home-manager.nixosModules.home-manager
      {
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs outputs; };
        home-manager.users.ducky = {
          imports = [
            inputs.duckshell.homeManagerModules.default
            config.flake.modules.homeManager.cli-tools
            config.flake.modules.homeManager.dev-tools
            config.flake.modules.homeManager.duckshell
            config.flake.modules.homeManager.ducky
            config.flake.modules.homeManager.fonts
            config.flake.modules.homeManager.fzf
            config.flake.modules.homeManager.git
            config.flake.modules.homeManager.hyprland
            config.flake.modules.homeManager.intellij
            config.flake.modules.homeManager.kitty
            config.flake.modules.homeManager.nix
            config.flake.modules.homeManager.nixpkgs
            config.flake.modules.homeManager.nvim
            config.flake.modules.homeManager.rclone
            config.flake.modules.homeManager.streaming
            config.flake.modules.homeManager.stylix
            config.flake.modules.homeManager.wayland
            config.flake.modules.homeManager.zsh
          ];
          
          home.stateVersion = "24.05"; # Do not change
          wayland.windowManager.hyprland.settings.monitor = [ ",preferred,auto,auto" ];
        };
      }
    ];
  };
}
