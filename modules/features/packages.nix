{ inputs, ... }: {
  flake.modules.nixos.packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      inputs.waywallen.packages.${pkgs.stdenv.hostPlatform.system}.waywallen-layer-shell
      sbctl
      piper
      cachix
      nix-output-monitor
      nvd
      nh
      bat
      gcc
      rustup
      unzip
      powershell
      unrar
      rar
      p7zip
      android-tools
      nurl
      ddcutil
      pulseaudio
      python3
      xwayland-satellite
      harfbuzzFull # this is for l4d2 so it doesnt crash
      imagemagick
      cliphist
      wget
      git
      git-lfs
      fastfetch
      btop
      tree
      feh
      bubblewrap
      mpvpaper
      playerctl
      winetricks
      protontricks
      wineWow64Packages.stable
      linux-wallpaperengine
      javaPackages.compiler.temurin-bin.jdk-25
    ];

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
    ];

    programs = {
      tack.enable = true;

      appimage = {
        enable = true;
        binfmt = true;
        package = pkgs.appimage-run.override {
          extraPkgs = pkgs: [
            pkgs.icu
            pkgs.libxcrypt-legacy
            pkgs.libva
            pkgs.libdrm
          ];
        };
      };

      nix-ld = {
        enable = true;
        libraries = [
          pkgs.libGL
          pkgs.SDL2
          (pkgs.runCommand "steamrun-lib" { } "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
        ];
      };

      gpu-screen-recorder = {
        enable = true;
        ui.enable = true;
      };

      fish.enable = true;

      coolercontrol.enable = true;

    };
  };
}
