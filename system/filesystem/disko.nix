{ self, inputs, ... }: {

  # ====== Nexus Drive Configuration ======
  flake.nixosModules.nexusDisko = { ... }: {
    
    fileSystems = {
      "/nix".neededForBoot = true;
      "/persistent".neededForBoot = true;
    };

    disko.devices = {
      nodev = {
        "/" = {
          fsType = "tmpfs";
          mountOptions = [
            "size=25%"
            "mode=755"
          ];
        };
      };

      disk.main = {
        device = "/dev/nvme0n1"; # SELECT CORRECT DISK HERE maybe even use UUID
        type = "disk";

        content = {
          type = "gpt";

          partitions = {
            boot = {
              name = "boot";
              size = "1M";
              type = "EF02"; # mode for BIOS boot
           };

          esp = {
            name = "ESP";
            size = "1G";
            type = "EF00"; # mode for UEFI boot

            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [ "fmask=0077" "dmask=0077" ]; # makes files and directories only accessible to the owner
            };
          };

          swap = {
            size = "32G";

            content = {
              type = "swap";
              resumeDevice = true;
            };
          };

          root = {
            name = "root";
            size = "100%";

            content = {
              type = "btrfs";
              extraArgs = ["-f"];

              subvolumes = {
                "/persistent" = {
                  mountOptions = ["subvol=persistent" "noatime"];
                  mountpoint = "/persistent";
                };

                "/nix" = {
                  mountOptions = ["subvol=nix" "noatime"];
                  mountpoint = "/nix";
                };
              };
            };
          };
        };        
      };
    };
  };
};
}
