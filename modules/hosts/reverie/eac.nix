{ inputs, ... }: {
  flake.modules.nixos.eac =
    {
      lib,
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.cachyos.nixosModules.cachyos-eac
        inputs.cachyos.nixosModules.epic-eac
      ];

      # options.services.cachyos-eac.enable =
      #   (lib.mkEnableOption "CachyOS Easy Anti-Cheat and EAC service integration")
      #   // {
      #     default = true;
      #   };

      boot.kernelPackages = lib.mkOverride 49 pkgs.cachyosKernels.linuxPackages-cachyos-eac;
      nixpkgs.overlays = [ inputs.cachyos.overlays.pinned ];
      cachyos-eac.enable = true;
      services.epic-eac.enable = true;

      boot.kernelParams = lib.mkAfter [
        "amd_iommu=force_isolation"
        "cpufreq.default_governor=performance"
      ];

      environment.systemPackages = [
        pkgs.sbctl
        pkgs.epic-games-launcher
      ];
    };
}
