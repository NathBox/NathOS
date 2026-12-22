{ ... }: {

  # ====== Mullvad VPN ====== 
  flake.nixosModules.mullvad = { pkgs-unstable, ... }: {
    services.mullvad-vpn = { 
      enable = true;
      gui.enable = true;
      package = pkgs-unstable.mullvad;
    };
  };
}
