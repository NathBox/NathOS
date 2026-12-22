{self, inputs, moduleWithSystem, ... }: {
  flake.nixosModules.noctalia = moduleWithSystem ({ self', ... }: { ... }: {
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
      package = self'.packages.noctalia;
    };
  });
  perSystem = { pkgs, ... }: {
    packages.noctalia = inputs.wrappers.wrappers.noctalia.wrap { 
      inherit pkgs;
      settings = {
      };
    };
 };
}
