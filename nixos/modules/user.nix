{
  flake.nixosModules.user = {
    self',
    config,
    lib,
    ...
  }: {
    programs.nushell = {
      enable = true;
      package = self'.packages.nu.wrap {
        "config.nu".content = ''
          $env.FLAKE = '/home/cinnamon/nix'
          $env.NH_FLAKE = $env.FLAKE
        '';
      };
    };

    environment.shells = [
      "/run/current-system/sw/bin/nu"
      (lib.getExe config.programs.nushell.package)
    ];
    users.users.cinnamon = {
      isNormalUser = true;
      extraGroups = ["wheel" "networkmanager" "input" "ydotool" "gamemode"];
      shell = config.programs.nushell.package;
    };
  };
}
