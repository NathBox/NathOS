{ ... }: {

  flake.nixosModules.appimage = { pkgs, ... }: {

    # ====== App-image ====== #
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
 };
}
