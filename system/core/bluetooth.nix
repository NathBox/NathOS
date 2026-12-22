{ ... }: { 
  flake.nixosModules.bluetooth = { pkgs, ... }: {

  # ====== Bluetooth  ====== #
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;
}; 
}

