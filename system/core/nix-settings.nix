{inputs, moduleWithSystem, ...}: {
  perSystem = {system, ...}: {
    _module.args = {
      unfreePkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      unstablePkgs = import inputs.nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      # Make flakeLocation universally addressable
      #flakeLocation = builtins.getEnv "PWD";
    };
  };
  
  flake.nixosModules.nix = moduleWithSystem ({ unstablePkgs, inputs', ... }: {
    nixpkgs.config.allowUnfree = true;
    nix = {
      settings = {
        cores = 6;
        trusted-users = ["root" "nath"];
        download-buffer-size = 524288000;
        experimental-features = [ "nix-command" "flakes" ];
      };
    #  nixPath = ["nixpkgs=${inputs.nixpkgs}"];
    #  optimise.automatic = true;
    };
 
   _module.args = {
    pkgs-unstable = unstablePkgs;
    inherit inputs';
      };
  });
    #nixpkgs = {
    #  config = {
    #    allowUnfree = true;
    #    packageOverrides = pkgs: {
    #      pkgs-unstable = import inputs.nixpkgs-unstable {
    #        config = {
    #          allowUnfree = true;
    #        };
    #      };
    #    };
    #  };
    #};
  
}
