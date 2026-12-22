{...}: {
  flake.nixosModules.amdDrivers = {pkgs, pkgs-unstable, ...}: {
    
    # ====== AMD GPU Drivers ====== #
    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
        package = pkgs-unstable.mesa;
        extraPackages = with pkgs; [
         # rocmPackages.clr.icd #uncheck for davinci if flake doesnt provide
        ];
      };
    amdgpu = {
      initrd.enable = true; # loads amdgpu in kernelModule to fix low res boot
      opencl.enable = false; # enable if a program like davinci needs opencl support 
    };
    };

    boot.kernelParams = [
     # "amdgpu.ppfeaturemask=0xffffffff" # Used to unlock all power control of GPU for tuning
    ];

    # For rOCM
    systemd.tmpfiles.rules = [
      "L+ /opt/rocm - - - - ${pkgs.rocmPackages.clr}"
    ];
  };
}

