{self, inputs, moduleWithSystem, ... }: {
  # ====== Noctalia ====== #
  flake.nixosModules.noctalia = moduleWithSystem ({ self', pkgs, ... }: { ... }: {
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
      package = self'.packages.noctalia;
    };
 
  # ====== Noctalia Brightness Config ====== #
  environment.systemPackages = [ pkgs.ddcutil ]; 
  hardware.i2c.enable = true;
  boot.kernelModules = [ "i2c-dev" ];

  });
  perSystem = { pkgs, ... }: {
    packages.noctalia = inputs.wrappers.wrappers.noctalia.wrap { 
      inherit pkgs;
      settings = {
      };
    };
 };
}
