{ inputs, moduleWithSystem, ... }: {
  
  # ====== Fish Shell ====== #
  perSystem = { pkgs, ... }: {
    packages.fish = inputs.wrappers.wrappers.fish.wrap {
      inherit pkgs;

      shellAliases = {
        ls = "eza --icons";
        update = "nh os switch --update /home/nath/NathOS/";
        rebuild = "nh os switch /home/nath/NathOS/";
      };

      configFile.content = ''
        if status is-interactive
          ${pkgs.fastfetch}/bin/fastfetch
        end
      '';
    };
  };

  flake.nixosModules.fish = moduleWithSystem
    ({ self', ... }: { ... }: {
      programs.fish = {
        enable = true;
        package = self'.packages.fish;
      };

      users.users.nath.shell = self'.packages.fish;
      environment.shells = [ self'.packages.fish ];
    });
}

