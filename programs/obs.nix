{ ... }: {
   # ====== OBS Studio ====== #
  flake.nixosModules.obs = { pkgs, pkgs-unstable, ... }: {
    programs.obs-studio = {
      enable = true;
      #package = pkgs-unstable.obs-studio;
      plugins = (with pkgs.obs-studio-plugins; [
        obs-tuna
        obs-3d-effect
        input-overlay
        obs-source-clone
       # obs-shaderfilter
        obs-freeze-filter
        #  obs-composite-blur
        #obs-vertical-canvas
        obs-pipewire-audio-capture
        obs-multi-rtmp
      ])

      ++

      (with pkgs-unstable.obs-studio-plugins; [
      #obs-composite-blur
      ]);
    };
  };
}
