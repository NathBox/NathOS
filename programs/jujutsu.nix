{ inputs, moduleWithSystem, ... }: {
  
  # ====== Jujutsu ====== #
  perSystem = { pkgs, ... }: {
    packages.jujutsu = inputs.wrappers.wrappers.jujutsu.wrap {
      inherit pkgs;
      settings = {
        user.name = "NathBox";
        user.email = "nathbox@protonmail.com";

        ui.default-command = "log";

        aliases = {
          st = [ "status" ];
          l = [ "log" "-r" "all()" ];
        };
      };
    };
  };

  flake.nixosModules.jujutsu = moduleWithSystem
    ({ self', ... }: { ... }: {
      environment.systemPackages = [
        self'.packages.jujutsu
      ];
    });
}

