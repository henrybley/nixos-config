{ inputs, ... }:
{
  flake.modules.nixos.ducky =
    { pkgs, ... }:
    {
      users.users.ducky = {
        isNormalUser = true;
        description = "ducky";
        extraGroups = [
          "wheel"
          "networkmanager"
          "libvirtd"
          "flatpak"
          "audio"
          "video"
          "plugdev"
          "input"
          "kvm"
          "qemu-libvirtd"
        ];
        openssh.authorizedKeys.keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGqtJZJLCo3aOx5ykz0mS5fsRNUq2LkEmq4CYdj/sUwu nix-laptop"
        ];
        packages = [ inputs.home-manager.packages.${pkgs.system}.default ];
      };
    };

  flake.modules.homeManager.ducky =
    { config, lib, ... }:
    {
      home.username = lib.mkDefault "ducky";
      home.homeDirectory = lib.mkDefault "/home/${config.home.username}";
    };
}
