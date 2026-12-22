{ moduleWithSystem, self, inputs, ... }: {
   
  # ====== Hyprland ====== #
  flake.nixosModules.hyprland = moduleWithSystem ({ self', ... }: { pkgs, ... }: {
    programs.hyprland = {
      enable = true;
      package = self'.packages.hyprland;
      withUWSM = true;
      portalPackage = pkgs.xdg-desktop-portal-hyprland;
      xwayland.enable = true;
    };
  });
   
    perSystem = { pkgs, ... }: let
      base = pkgs.hyprland;
      hyprlandConfig = builtins.path {
        path = ./config/.;
        name = "hyprland-config";
      }; 
  in {
      packages.hyprland = inputs.wrappers.lib.wrapPackage {
        inherit pkgs;
        package = base;
        flags = {
          "--config" = "${hyprlandConfig}./hyprland.lua";
        };
  
        passthru = base.passthru or { };
      };
    }; 
}

