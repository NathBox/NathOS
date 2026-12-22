{  inputs, moduleWithSystem, ... }: {
  flake.nixosModules.alacritty = moduleWithSystem ({self', ...}: { ... }: {
    environment.systemPackages = with self'.packages; [ alacritty ];
  });

  perSystem = {pkgs, ...}: {
    packages.alacritty = inputs.wrappers.wrappers.alacritty.wrap {
      inherit pkgs;
      settings = {
        font.size = 15;
        
        window = {
          opacity = 0.9;
          position = {
            x = 6;
            y = 6;
          };
          dimensions = {
            columns = 60;  
            lines = 25;
          };
        };
        general.import = ["./themes/nord.toml"];
      };
    };
  };
}

