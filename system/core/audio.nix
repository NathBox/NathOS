{ ... }: {
  flake.nixosModules.audio = { pkgs, ... }: {
    # ====== Audio ====== #
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      jack.enable = true;
    };

    security.rtkit.enable = true; # Real time audio application process scheduling 
  };
}
