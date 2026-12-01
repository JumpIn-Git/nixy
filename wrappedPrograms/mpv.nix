{
  flake.wrappers.mpv = {
    wlib,
    pkgs,
    ...
  }: {
    imports = [wlib.wrapperModules.mpv];
    script = {
      modernz = {
        path = pkgs.mpvScripts.modernz;
      };
      mpris = {
        path = pkgs.mpvScripts.mpris;
      };
    };

    "mpv.conf".content = ''
      osc=no
    '';
  };
}
