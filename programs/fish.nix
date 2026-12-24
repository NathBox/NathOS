{ inputs, self, moduleWithSystem, ... }: {
  
  # ====== Fish Shell ====== #
  perSystem = { pkgs, self', ... }: {
    packages.fish = inputs.wrappers.wrappers.fish.wrap {
      inherit pkgs;

      shellAliases = {
        ls = "eza --icons";
        update = "nh os switch --update /home/nath/NathOS/";
        rebuild = "nh os switch /home/nath/NathOS/";
        jjc = "jj commit -m";
        jjb = "jj bookmark set main -r @-";
        jjh = "jj git push --bookmark main";
      };

      configFile.content = ''
        if status is-interactive
          ${self'.packages.fastfetch}/bin/fastfetch
        end
        
        function jjf
            jj git fetch
            and jj rebase -d main@origin
        end
        
        function jjj
            jj commit -m "NathOS 3.0"
            and jj bookmark set main -r @-
            and jj git push --bookmark main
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

