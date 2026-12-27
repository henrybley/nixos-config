{
    flake.modules.nixos.music-production =
    { lib, pkgs, ... }:
    let
      # Helper function for plugin paths
      makePluginPath =
        format:
        (lib.makeSearchPath format [
          "$HOME/.nix-profile/lib"
          "/run/current-system/sw/lib"
          "/etc/profiles/per-user/$USER/lib"
        ])
        + ":$HOME/.${format}";
      vstPlugins = import ../pkgs/vst3-plugins.nix { inherit pkgs; };
    in
    {
      environment.systemPackages = with pkgs; [
        # audio metering
        openmeters

        # DJing
        mixxx

        # DAW
        bitwig-studio5

        # VST Support
        yabridge
        wine
        winetricks

        # Native Linux VSTs and Synthesizers
        vital
        cardinal

        vstPlugins.Polarity-MD
        vstPlugins.Polarity-SC-Dark
        vstPlugins.Serum2
        vstPlugins.FreeComp
        vstPlugins.FreeEQ
        vstPlugins.FreeStrip
        vstPlugins.FreeClip2
        vstPlugins.FreeDelay
        vstPlugins.FreeGain
        vstPlugins.FreeGate
        vstPlugins.FreeConvolve
        vstPlugins.FreeMeter
        vstPlugins.FreeReverb
        vstPlugins.FreeCrush
        
        # Libraries for the Polarity MD plugin
        glib
        gtk3
        libsoup_3
        webkitgtk_4_1

        # Effects and Processing
        calf
        lsp-plugins
        x42-plugins
        zam-plugins

        # Audio utilities
        qjackctl
        helvum
        pavucontrol

        # Plugin hosts and utilities
        carla
        jalv

        # Audio analysis and utilities
        sonic-visualiser
      ];

      # Enhanced environment variables for plugin discovery
      environment.variables = {
        DSSI_PATH = lib.mkDefault (makePluginPath "dssi");
        LADSPA_PATH = lib.mkDefault (makePluginPath "ladspa");
        LV2_PATH = lib.mkDefault (makePluginPath "lv2");
        LXVST_PATH = lib.mkDefault (makePluginPath "lxvst");
        VST_PATH = lib.mkDefault (makePluginPath "vst");
        VST3_PATH = lib.mkDefault (makePluginPath "vst3");
        CLAP_PATH = lib.mkDefault (makePluginPath "clap");
      };

      # Additional audio-specific system configuration
      security.pam.loginLimits = [
        {
          domain = "@audio";
          item = "memlock";
          type = "-";
          value = "unlimited";
        }
        {
          domain = "@audio";
          item = "rtprio";
          type = "-";
          value = "95";
        }
        {
          domain = "@audio";
          item = "nofile";
          type = "soft";
          value = "99999";
        }
        {
          domain = "@audio";
          item = "nofile";
          type = "hard";
          value = "99999";
        }
      ];

      # Ensure audio group exists and has proper permissions
      users.groups.audio = { };

      # CPU governor for consistent performance
      powerManagement.cpuFreqGovernor = "performance";

      # Additional services that can help with audio production
      services.udev.extraRules = ''
        # Increase priority for audio interfaces
        SUBSYSTEM=="usb", ATTRS{idVendor}=="*", ATTRS{idProduct}=="*", TAG+="uaccess"
      '';
    };
}
