{ ... }: {

  # ====== SystemD Boot-Loader ======  
  flake.nixosModules.bootloader = { pkgs, ... }: {
    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
  };
}
