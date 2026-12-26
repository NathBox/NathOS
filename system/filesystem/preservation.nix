{ self, inputs, ... }: {
 
  # ====== Preservation ======
  flake.nixosModules.nexusPreservation = { ... }: {
  
    # Tells systemd to make machine-id if we dont have one yet 
    boot.initrd.systemd.tmpfiles.settings = {
      preservation."/sysroot/persistent/etc/machine-id".f.argument = "uninitialized";
    };

    # Adjusts the machine-ID commit service for the persisted machine-ID file
    systemd.services.systemd-machine-id-commit = { 
      unitConfig.ConditionPathIsMountPoint = [
        "" # Clear the service's original mount-point condition
        "/persistent/etc/machine-id" # Run only when this path is the mount point
      ];
      
      serviceConfig.ExecStart = [ 
        "" # Clears the service's original start command 
        "systemd-machine-id-setup --commit --root /persistent" # Commit the machine-ID at our root directory
      ];
    };

    boot.tmp.cleanOnBoot = true;

    preservation = {
      enable = true;

       preserveAt."/persistent" = {
         directories = [
           "/etc/nixos"
           "/etc/ssh"
           "/etc/mullvad-vpn"
           #"/var/cache/mullvad-vpn"
           "/var/lib/bluetooth"
           "/var/log"
           {
           directory = "/var/lib/nixos";
           inInitrd = true;
           }
         ];

         files = [
           {
             file = "/etc/machine-id"; 
             inInitrd = true;
             how = "symlink";    
             configureParent = true;
           }
          #"passwd"
         ];
         
        # {
        #   # users.mutableUsers is set to true by default, passwords are set only via passwd，this is the only location where password hashes are stored
        #   # if not preserved the passwords will be lost upon every reboot
        #   file = "/etc/shadow";
        #   group = "shadow";
        #   mode = "0640";
        # } 
         
      # Preserve user files
       users.nath = {
         commonMountOptions = [
           "x-gvfs-hide"
         ];
         
         directories = [ "." ];
      
     #   files = [
     #  ];
     };
       };
    };
  };
}
