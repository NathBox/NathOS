{  inputs, moduleWithSystem, ... }: {
  # ====== Fastfetch ====== #
  flake.nixosModules.fastfetch = moduleWithSystem ({ self', ... }: { ... }: {
    environment.systemPackages = with self'.packages; [
      fastfetch
    ];
  });
  perSystem = { pkgs, ... }: {
    packages.fastfetch = inputs.wrappers.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.fastfetch;
      flags."--config" = "${./config.jsonc}";
    };
  };
}
