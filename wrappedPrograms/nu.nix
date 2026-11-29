{
  flake.wrappers.nu = {
    pkgs,
    wlib,
    ...
  }: {
    imports = [wlib.wrapperModules.nushell];
    config.runtimePkgs = with pkgs; [carapace];
    config."config.nu".content = ''
      source ${pkgs.nix-your-shell.generate-config "nu"}

      $env.config = {
        show_banner: false
        completions: {
          external: {
            enable: true
            completer: {|place: record|
                carapace ($place.command | first) nushell ...$place.command | from json
            }
          }
        }
      }

      alias own = sudo chown $"($env.USER):(id -gn)"
    '';
  };
}
