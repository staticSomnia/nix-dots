{ moduleWithSystem, inputs, ... }: {
  flake.modules.homeManager.homepackages = moduleWithSystem (
    { inputs', ... }:
    { pkgs, config, ... }: {

      imports = [
        inputs.rosemary.homeManagerModules.default
      ];

      home = {
        packages = with pkgs; [
          osu-lazer-bin
          proton-vpn
          qdirstat
          ffmpeg
          gale
          faugus-launcher
          sm64coopdx
          goverlay
          gimp
          video-trimmer
          constrict
          heroic
          easyeffects
          scrcpy
          protonplus
          qbittorrent
          cava
          fast
          tmux
          yazi
          yaziPlugins.git
          itch
          pcsx2
          rpcs3
          shadps4
          shadps4-qtlauncher
          # inputs.audiorelay.packages.${pkgs.stdenv.hostPlatform.system}.audio-relay
          inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
          inputs.seanime-denshi.packages.${pkgs.stdenv.hostPlatform.system}.seanime-denshi
          inputs.butter.packages.${pkgs.stdenv.hostPlatform.system}.default
          (inputs.quadra.packages.${pkgs.stdenv.hostPlatform.system}.quadra.overrideAttrs (old: {
            checkFlags = (old.checkFlags or [ ]) ++ [
              "--skip=backend::quadra_rosemary::tests::the_light_archive_is_used_when_it_starts"
            ];
          }))
          config.programs.rosemary.package
        ];
      };

      programs = {
        nix-search-tv.enable = true;

        television.enable = true;

        mpv = {
          enable = true;
          scripts = [
            inputs.material-osc.packages.${pkgs.stdenv.hostPlatform.system}.default
            pkgs.mpvScripts.thumbfast
          ];
        };

        aria2.enable = true;
        aria2p.enable = true;

        vscode = {
          enable = true;
          package = pkgs.vscode.fhs;
        };

        eza = {
          enable = true;
          icons = "always";
          colors = "always";
        };

        obs-studio = {
          enable = true;
        };

        yt-dlp.enable = true;

        mangohud.enable = true;

        rosemary.steam.enable = true;

        firefox.enable = true;

        lazygit = {
          enable = true;
          enableFishIntegration = true;
        };

        starship = {
          enable = true;
          enableFishIntegration = true;
          settings = {
            add_newline = true;
            command_timeout = 1300;
            scan_timeout = 50;
          };
        };

        zellij = {
          enable = true;
        };

        helix = {
          enable = true;
          # settings = {
          #   theme = "gruvbox";
          # };

          extraPackages = with pkgs; [
            nixd
            ty
            rust-analyzer
          ];
        };

        ghostty.enable = true;

        kitty = {
          enable = true;
          settings = {
            font_family = "family='JetBrainsMono Nerd Font Mono' postscript_name=JetBrainsMonoNFM-Regular";
            shell = "/run/current-system/sw/bin/fish";

            background_opacity = "0.5";
            background_blur = 1;
            hide_window_decorations = "no";
            linux_display_server = "wayland";
            resize_debounce_time = "0.1";
            sync_to_monitor = true;

            cursor_shape = "beam";
            cursor_blink_interval = "0.5";
            cursor_trail = 1;
            cursor_trail_decay = "0.1 0.4";

            scrollback_lines = 200000;
            scrollbar = "scrolled-and-hovered";

            copy_on_select = true;
            mouse_hide_while_typing = true;

            enable_audio_bell = false;
            window_alert_on_bell = false;
            confirm_os_window_close = 0;

            tab_bar_style = "powerline";
            tab_bar_min_tabs = 1;
          };
        };
      };
    }
  );
}
