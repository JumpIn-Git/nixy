{
  flake.nixosModules.gaming = {pkgs, ...}: {
    programs = {
      steam = {
        enable = true;
        extraCompatPackages = [pkgs.proton-ge-bin];
      };
      gamescope.enable = true;
      gamemode = {
        enable = true;
        settings.custom = {
          start = "${pkgs.libnotify}/bin/notify-send 'GameMode started'";
          end = "${pkgs.libnotify}/bin/notify-send 'GameMode ended'";
        };
      };
    };

    services.ratbagd.enable = true;
    environment.systemPackages = with pkgs; [
      piper
      (prismlauncher.override {
        jdks = [
          pkgs.temurin-jre-bin-21
        ];
      })
      samrewritten
      scanmem
      mangohud
    ];
  };
}
