# ====== Flake Parts ====== #
  { inputs, ... }: {
    imports = [
      inputs.disko.flakeModules.default
    ];

    config.systems = [ 
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
  }
