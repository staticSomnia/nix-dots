{ self, inputs, ... }: {
  flake.nixosConfigurations.reverie = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      # inputs.chaotic.nixosModules.default
      self.nixosModules.reverieHardware
      self.nixosModules.reverieImports
      self.nixosModules.determinate
    ];
  };
}
