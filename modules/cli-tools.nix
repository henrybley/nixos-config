{
  flake.modules.nixos.cli-tools =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        lm_sensors
        socat
        vim
        wget
      ];
    };
  flake.modules.homeManager.cli-tools =
    { pkgs, ... }:
    {
      programs.eza = {
        enable = true;
        extraOptions = [
          "-1"
          "--icons"
          "--git"
          "-a"
        ];
      };

      programs.bat = {
        enable = true;
      };

      programs.zsh.shellAliases = {
        cat = "bat";
      };

      home.packages = with pkgs; [
        tree
        coreutils
        fd
        btop-rocm
        httpie
        jq
        procs
        ripgrep
        tldr
        zip
        unzip
      ];
    };
}
