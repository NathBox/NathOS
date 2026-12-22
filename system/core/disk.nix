{ ... }: {
  flake.nixosModules.disk = { pkgs, ... }: {

  # ====== Disk Utlites ======
  services = {
    gvfs.enable = true; 
    udisks2.enable = true;
    usbmuxd.enable = true;
  #  dbus.enable = true;
    fstrim = {
      enable = true;
      interval = "weekly";
    };
  };
  };
}
