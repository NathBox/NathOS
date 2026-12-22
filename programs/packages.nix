{ ... }: {
  
  # ====== System Nexus Packages ======
  flake.nixosModules.packages = { pkgs, pkgs-unstable, inputs', ... }: {
    environment.systemPackages = (with pkgs; [
      wget
      gh
      curl
      screen
      wineWow64Packages.waylandFull
      winetricks
      libimobiledevice
      #Cli Tools and Terminals
      cool-retro-term
      eza
      vim
      unzip
      unrar
      zip
      fd
      runapp
      #asciiquarium
      btop
      caligula # etcher alternative
      yt-dlp
      #wev
      #steamcmd
      #nix-index
      #comma
      ffmpeg_6
      #vkbasalt
      xremap
      file-roller
      kdePackages.filelight

      #Media
      mpv
     # vlc
      gimp3
      qbittorrent
      audacity
     # ardour
      #subtitleedit
      #freetube
      pear-desktop
      #jellyfin-media-player
      #jellyfin-mpv-shim

      #Audio and Bluetooth
      pavucontrol
      bluez
      bluez-tools

      obsidian
     # monero-gui
     # bitcoin
      libreoffice
      #anki-bin
      ifuse
      xdg-user-dirs


      # ====== AI Shit ======
      #lmstudio
      #kdePackages.kdenlive
      python312
      python312Packages.pip
      #openai-whisper
      #vesktop
      inputs'.helium.packages.default
      #davinci-resolve-studio-cracked
     # mullvad-vpn
    ])

    ++

    (with pkgs-unstable; [
    #mullvad-vpn
    vesktop
    fluxer-bin
    ]);

    # ====== Package Build Fail Workarounds ======
    documentation.doc.enable = false;

  };
}
