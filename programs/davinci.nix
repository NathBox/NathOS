{ moduleWithSystem, self, ... }: {
  flake.nixosModules.davinci = moduleWithSystem ({self', ...}: { ... }: {
    environment.systemPackages = with self'.packages; [
      davinci-resolve
      #rocmPackages.clr.icd #just incase flake doesnt properly implement this package
    ];
  });
  perSystem = {inputs', ...}: {
    packages.davinci-resolve = inputs'.davinci.packages.default;
  };
}

