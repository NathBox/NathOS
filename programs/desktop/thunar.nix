{ ... }: {
  flake.nixosModules.thunar = { pkgs, ... }: {
    
      # ====== Thunar ====== #
      programs.thunar = {
        enable = true;
        #package = self'.packages.thunar;
        plugins = with pkgs; [
          thunar-volman
          thunar-archive-plugin
          thunar-media-tags-plugin
        ];
      };
  };

#  perSystem = { pkgs, lib, self', ... }: {
#    packages.thunar = pkgs.thunar;
#  };
}

