{ self, moduleWithSystem, ... }: {
  
  # ====== Desktop Module ====== #
  flake.nixosModules.desktop = moduleWithSystem ({pkgs, ...}: { ... }: let
    modules = with self.nixosModules; [
      hyprland
      noctalia
      noctalia-greeter
      cursor
      fonts
      gtk
      xdg
      thunar
    ];
  in {
    imports = modules;
    environment.systemPackages = with pkgs; [
    ];
  });
}
