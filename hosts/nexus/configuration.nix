{ self, inputs, ... }: {
 
  # ====== System Nexus Declaration ====== #
  flake.nixosConfigurations.nexus = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      filesystem
      core
      nexusConfig
      amdDrivers
      udev
      appimage
      udiskie
      desktop
      packages
      fastfetch
      alacritty
      gaming
      git
      jujutsu
      mullvad
      obs
      davinci
      #vm
      fish
    ];
  }; 

 
  # ====== System Nexus Configuration ====== # 
  flake.nixosModules.nexusConfig = { pkgs, pkgs-unstable, ...}: {
    imports = [ ./_hardware-configuration.nix ]; 


    # ====== Kernel ====== # 
    boot = {
     # kernelPackages = pkgs.linuxPackages_latest;
      kernelPackages = pkgs.linuxPackages_zen; # Zen Kernel for Gaming
      kernelParams = [ 
      #"quiet" # Disables Systemd Load screen for faster boot
      ];
    };


    # ====== SystemD Init Settings ====== #
    #services.journald.settings.Journal = "SystemMaxUse=50M";
    #systemd.services.NetworkManager-wait-online.wantedBy = lib.mkForce []; # Skips NetworkManager in startup boot time


    # ====== CPU Scheduler ====== #
    services.scx-loader = {
      enable = true;
      config.default_sched = "scx_lavd"; # specifices the scheduler package
    };


    # ====== Nexus Users ====== #
    users.users.nath = {
      isNormalUser = true;
     # initialPassword = "asdf";
      hashedPasswordFile = "/persistent/passwd"; # makes password file, use mkpasswd -m yescrypt > /persistent/passwd
      extraGroups = [ "wheel" "input" "networkmanager" ]; 
    };
    users.mutableUsers = true; # Makes sure passwords can be changed imperatively


    # ====== Nexus Networking ====== #
    networking = {
      hostName = "nexus";
      networkmanager.enable = false;
      dhcpcd.enable = false;
      nameservers = ["185.228.168.9" "185.228.169.9"]; # DNS Server Config

      interfaces.enp6s0 = {
        ipv4.addresses = [{
          address = "192.168.0.15"; #.45
          prefixLength = 24;
         }];
       };
      defaultGateway = {
        address = "192.168.0.1";
        interface = "enp6s0";
      };
      firewall = {
        enable = true;
        allowedTCPPorts = [ 80 443 7777 ]; # 2456 2457 2458 for Valheim and 7777 for terraria
        allowedUDPPorts = [ 7777 ];
      };
    };
 };
}

