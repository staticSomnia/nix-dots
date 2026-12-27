{ inputs, ... }: {
  flake.modules.nixos.common = { pkgs, ... }: {

    imports = [
      inputs.laminix.nixosModules.default
      inputs.bootvine.nixosModules.default
    ];

    nix = {
      settings = {
        trusted-users = [
          "root"
          "somnia"
        ];
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        auto-optimise-store = true;
        max-jobs = "auto";
        cores = 0;

        extra-substituters = [
          "https://install.determinate.systems"
          "https://cache.manic.systems"
          "https://cache.lantian.pub/lantian"
        ];
        extra-trusted-public-keys = [
          "cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM="
          "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        ];
      };

      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d";
      };
    };

    security.pam.loginLimits = [
      {
        domain = "somnia";
        item = "memlock";
        type = "soft";
        value = "unlimited";
      }
      {
        domain = "somnia";
        item = "memlock";
        type = "hard";
        value = "unlimited";
      }
    ];

    services.bootvine.enable = true;

    environment.laminix.enable = true;

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
      FLAKE = "/home/somnia/nix";
      NH_FLAKE = "/home/somnia/nix";
      NH_HOME_FLAKE = "/home/somnia/nix";
      TACK_NIX_CONF_TOKENS = "1";
    };

    time.timeZone = "Asia/Riyadh";

    i18n.defaultLocale = "en_US.UTF-8";

    services.xserver.xkb = {
      layout = "us,ara";
      options = "caps:escape";
      variant = "";
    };

    users.users."somnia" = {
      isNormalUser = true;
      description = "staticSomnia";
      extraGroups = [
        "networkmanager"
        "wheel"
        "gamemode"
        "video"
        "i2c"
      ];
      shell = pkgs.fish;
    };

    nixpkgs.config.allowUnfree = true;

    documentation.enable = false;

    system.stateVersion = "26.05";
  };
}
