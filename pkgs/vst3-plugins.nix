{ pkgs }:

let
  patchVst3 =
    {
      name,
      sha256,
      file ? name, # bundle name on disk, may contain spaces
      extraLibs ? [ ],
    }:
    let
      commonLibs = with pkgs; [
        fontconfig
        freetype
        stdenv.cc.cc.lib
      ];
      allLibs = commonLibs ++ extraLibs;
      soDir = "$out/lib/vst3/${file}.vst3/Contents/x86_64-linux";
    in
    pkgs.stdenv.mkDerivation {
      inherit name;
      src = pkgs.requireFile {
        name = "${name}.so";
        inherit sha256;
        message = ''
          This plugin is not in the Nix store. Run:
            cp "$HOME/.vst3/${file}.vst3/Contents/x86_64-linux/${file}.so" /tmp/${name}.so
            nix-store --add-fixed sha256 /tmp/${name}.so
        '';
      };

      nativeBuildInputs = [ pkgs.patchelf ];
      buildInputs = allLibs;

      unpackPhase = "true"; # skip — src is a single .so file

      installPhase = ''
        mkdir -p "${soDir}"
        cp $src "${soDir}/${file}.so"
        chmod +w "${soDir}/${file}.so"
        patchelf \
          --set-rpath "${pkgs.lib.makeLibraryPath allLibs}" \
          "${soDir}/${file}.so"
      '';
    };

  # Venn Audio plugins are built with JUCE, which dlopen()s X11/GL at runtime,
  # so these don't show up in ldd but must be on the rpath.
  vennLibs = with pkgs; [
    xorg.libX11
    xorg.libXext
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXcursor
    xorg.libXrender
    libGL
    alsa-lib
    curl
  ];

  venn =
    name: sha256:
    patchVst3 {
      inherit name sha256;
      extraLibs = vennLibs;
    };
in
{
  Polarity-MD = patchVst3 {
    name = "Polarity-MD";
    sha256 = "4db8f0a0e3b2db0725452ed0f06aaeeb497e49a865d81fda1b6ff2d75ea80f18";
  };

  Polarity-SC-Dark = patchVst3 {
    name = "Polarity-SC-Dark";
    sha256 = "4a7a8db99f555cc97169a65b8f43c44d42775302052238ef99719a14d1e50832";
    extraLibs = with pkgs; [
      wayland
      libxcb-wm
      xorg.libxcb
      xorg.libX11
      libGL
    ];
  };

  Serum2 = patchVst3 {
    name = "Serum2";
    sha256 = "404ac55e1d534501bd2b361d9e83e43a6e7c66e4d180ae4f63073fb9c2e2df9b";
    extraLibs = with pkgs; [
      xorg.libSM
      xorg.libICE
      xorg.libX11
      xorg.libXext
      xorg.libxcb
      xorg.xcbutil
      xorg.xcbutilcursor
      xorg.xcbutilkeysyms
      libxkbcommon
      glib
      cairo
      pango
      harfbuzz
      expat
      openssl
      curl
    ];
  };

  # ── Venn Audio Free Suite ──────────────────────────────────────────
  # Paste the hashes printed by the hash loop (step 2).
  FreeComp = venn "FreeComp" "d528e0478b67969326111672495946810580e752580bc1543b82f6124b4c776e";
  FreeEQ = venn "FreeEQ" "347cd644502210675b06044cddd259621282bb188b2bff381961b5f4cff0959d";
  FreeStrip = venn "FreeStrip" "94522af78de9effc108efa8dc96485b14e3aee2230edb244228f5903e004cc40";
  FreeClip2 = venn "FreeClip2" "9d07afb59e6dffb71677b4803fd6683b8b7bd7e63fd6a4a4d90ea1f4370764dd";
  FreeDelay = venn "FreeDelay" "7d599a66aa201efe98641060a03fcaa4e0bfe777229d372e53eff21f576f34b9";
  FreeGain = venn "FreeGain" "4303debe1b2bc0b5ef80fee51b43be433dae63319ce7b3308ed9cac189c57ccb";
  FreeGate = venn "FreeGate" "b6a43314fe4bd064e21a26bbc8f58938f816b17d1cfbb2524d6f955a5c723437";
  FreeConvolve = venn "FreeConvolve" "29f4780770d6bf9a68334b8baf090d5066a6857d0b2629209bea92427de400cd";
  FreeMeter = venn "FreeMeter" "dc2eb8cad0106b9c941ee0a6d9c516f050ecdd580debbc543072aebb73dc816c";
  FreeReverb = venn "FreeReverb" "9de1f895674abcfcdac79e9ac76ab72964ad7bf30bb2c29538c5d2daa88f5ad9";
  FreeCrush = venn "FreeCrush" "f92bdf6cfd13fc86980953804a0d94b94e1e9c683097e482fe74ef9a6b2d71af";
}
