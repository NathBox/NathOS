{ self, inputs, ... }: {
  flake.nixosModules.filesystem = { ... }: {
    imports = [
      inputs.disko.nixosModules.disko
      inputs.preservation.nixosModules.default
      self.nixosModules.nexusDisko
      self.nixosModules.nexusPreservation
    ];
  };
}
