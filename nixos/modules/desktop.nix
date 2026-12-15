{
  flake.nixosModules.desktop = {
    pkgs,
    inputs',
    self',
    ...
  }: {
    environment.systemPackages = with pkgs; [
      libnotify
      ffmpeg
      yt-dlp

      self'.packages.mpv
      self'.packages.stremio-legacy
      zennotes-desktop
      parabolic
      loupe
      gnome-calculator
      cheese

      discord
      qbittorrent
      inputs'.helium.packages.default
      inputs'.sonora.packages.default
    ];
    programs.localsend.enable = true;
    programs.localsend.package = with pkgs; (symlinkJoin {
      name = "localsend";
      paths = [localsend];
      nativeBuildInputs = [makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/localsend_app \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [zlib]}"
      '';
    });
    programs.obs-studio = {
      enable = true;
      plugins = [
        pkgs.obs-studio-plugins.obs-pipewire-audio-capture
        inputs'.obs-tt.packages.default
      ];
    };

    xdg.mime.defaultApplications = {
      "text/html" = "helium.desktop";
      "video/*" = "mpv.desktop";
      "application/x-bittorrent" = "org.qbittorrent.qBittorrent.desktop";
      "x-scheme-handler/magnet" = "org.qbittorrent.qBittorrent.desktop";
    };
  };
}
