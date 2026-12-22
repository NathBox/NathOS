{self, moduleWithSystem, ... }: {
  flake.nixosModules.name = moduleWithSystem ({ self', ... }: { ... }: let
    modules = with self.nixosModules; [];
  in {
    imports = modules;
    programs.name = {
      enable = true;
      package = self'.packages.name;
    };
  });
  perSystem = { pkgs, ... }: {
    packages.name = pkgs.name;
  };
}

