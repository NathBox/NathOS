{ ... }: { 
  flake.nixosModules.nh = { pkgs, ... }: {

  # ====== Nix Helper ====== #
  programs.nh = {
    enable = true; 
    clean = {
      enable = true;
      extraArgs = "--keep-since 8d --keep 7";
    };
    flake = "/home/nath/NathOS";
  }; 
};
}

