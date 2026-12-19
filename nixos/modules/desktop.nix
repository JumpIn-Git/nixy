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
      losange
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
    programs.obs-studio = {
      enable = true;
      plugins = with pkgs.obs-studio-plugins;[
        obs-pipewire-audio-capture
        obs-text-pthread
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
