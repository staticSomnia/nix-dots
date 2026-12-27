{ inputs, ... }: {
  flake.modules.nixos.umbriel = { pkgs, ... }: {
    imports = [
      inputs.umbriel.nixosModules.default
      inputs.noctalia.nixosModules.default
    ];

    environment.systemPackages = with pkgs; [
      luciole
    ];

    programs = {
      umbriel.enable = true;

      noctalia = {
        enable = true;

        # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
        recommendedServices.enable = true;
      };

      kdeconnect.enable = true;
    };

    systemd.user.units."xdg-desktop-autostart.target".enable = false;

    services.gnome.gnome-keyring.enable = true;
    security.pam.services.greetd.enableGnomeKeyring = true;

    xdg.portal = {
      enable = true;
      config.umbriel = {
        "org.freedesktop.impl.portal.FileChooser" = [
          "luciole"
          "gtk"
        ];
        "org.freedesktop.portal.Screenshot" = [ "umbriel" ];
        "org.freedesktop.portal.ScreenCast" = [ "umbriel" ];
      };
    };
  };
}
