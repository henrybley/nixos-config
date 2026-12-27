{ config, inputs, ... }:
{
  flake.nixosConfigurations.desk-duck = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      ../../hosts/desk-duck
      config.flake.modules.nixos.audio
      config.flake.modules.nixos.boot
      config.flake.modules.nixos.browsers
      config.flake.modules.nixos.bluetooth
      config.flake.modules.nixos.cli-tools
      config.flake.modules.nixos.creative
      config.flake.modules.nixos.desktop-apps
      config.flake.modules.nixos.dev-tools
      config.flake.modules.nixos.ducky
      config.flake.modules.nixos.gaming
      config.flake.modules.nixos.firejail
      config.flake.modules.nixos.fonts
      config.flake.modules.nixos.graphics
      config.flake.modules.nixos.hyprland
      config.flake.modules.nixos.locale
      config.flake.modules.nixos.ly
      config.flake.modules.nixos.networking
      config.flake.modules.nixos.nix
      config.flake.modules.nixos.nixpkgs
      config.flake.modules.nixos.nvim
      config.flake.modules.nixos.openssh
      config.flake.modules.nixos.podman
      config.flake.modules.nixos.printing
      config.flake.modules.nixos.streaming
      config.flake.modules.nixos.stylix
      config.flake.modules.nixos.thunar
      config.flake.modules.nixos.virtualisation
      config.flake.modules.nixos.wayland
      config.flake.modules.nixos.zsh
      inputs.musnix.nixosModules.musnix
      inputs.home-manager.nixosModules.home-manager
      {
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs; };
        home-manager.users.ducky = {
          imports = [
            config.flake.modules.homeManager.cli-tools
            config.flake.modules.homeManager.dev-tools
            config.flake.modules.homeManager.duckshell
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
