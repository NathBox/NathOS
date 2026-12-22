{self, moduleWithSystem, ... }: {
  flake.nixosModules.udiskie = { pkgs, ... }: {

    # System-managed udiskie config, rather than a file in your home directory.
    environment.etc."udiskie/config.yml".text = ''
      program_options:
        automount: true
        file_manager: "${pkgs.thunar}/bin/thunar"
    '';

    systemd.user.services.udiskie = {
      description = "udiskie removable-drive automounter";
      wantedBy = [ "default.target" ];

      serviceConfig = {
        ExecStart =
          "${pkgs.udiskie}/bin/udiskie --config /etc/udiskie/config.yml";
        Restart = "on-failure";
      };
    };
  };
}
