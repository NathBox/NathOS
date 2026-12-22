{self, ...}: {
  flake.nixosModules.core = {pkgs, pkgs-unstable, lib, ...}: let # might need lib
    modules = with self.nixosModules; [
      audio
      bootloader
      bluetooth
      disk
      nix
      nix-ld
      nh
      timezone
    ];
  in {
    imports = modules;

    services = {
      openssh = {
        enable = true;
	settings = {
	PermitRootLogin = "yes";
        };
      };
      avahi.enable = true;
      printing.enable = false;
    };
 
    environment.systemPackages = with pkgs; [
      vim
      unzip
      usbutils
      lsof
      gvfs
      libnotify
      curlWithGnuTls
      wget
    ];
    system.stateVersion = "24.05";
  };
}
