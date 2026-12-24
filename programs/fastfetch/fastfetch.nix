{  inputs, moduleWithSystem, ... }: {
  # ====== Fastfetch ====== #
  flake.nixosModules.fastfetch = moduleWithSystem ({self'}: { ... }: {
    environment.systemPackages = with self'.packages; [
      fastfetch
    ];
  });
  perSystem = {pkgs, ...}: {
    packages.fastfetch = inputs.wrappers.wrappers.fastfetch.wrap {
        inherit pkgs;
        settings = {
          flags."--config" = "${./config.jsonc}";
        };
      };

  };
}
