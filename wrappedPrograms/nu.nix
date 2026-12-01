{
  flake.wrappers.nu = {
    pkgs,
    wlib,
    lib,
    ...
  }: {
    imports = [wlib.wrapperModules.nushell];
    config.runtimePkgs = with pkgs; [carapace];
    config."config.nu".content = ''
      source ${pkgs.nix-your-shell.generate-config "nu"}
      source ${pkgs.runCommand "carapace.nu" {} ''
        ${lib.getExe pkgs.carapace} _carapace nushell >> "$out"
      ''}
      $env.config.show_banner = false

      alias own = sudo chown $"($env.USER):(id -gn)"
    '';
  };
}
