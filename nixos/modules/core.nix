{
  flake.nixosModules.core = {
    inputs,
    pkgs,
    ...
  }: {
    imports = [inputs.n-i-d.nixosModules.default];
    nixpkgs.config.allowUnfree = true;
    nix = {
      registry.n.flake = inputs.nixpkgs-unfree;
      channel.enable = false;
      settings = let
        cfg = (import ../../flake.nix).nixConfig;
      in {
        auto-optimise-store = true;
        trusted-users = ["@wheel"];
        inherit (cfg) extra-experimental-features;
        substituters = cfg.extra-substituters;
        trusted-public-keys = cfg.extra-trusted-public-keys;
      };
    };
    programs.git.enable = true;
    programs = {
      nix-ld = {
        enable = true;
        libraries = [
          (pkgs.runCommand "steamrun-lib" {} "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
        ];
      };
      nix-index-database.comma.enable = true;
      nh = {
        enable = true;
        clean.enable = true;
        package = pkgs.symlinkJoin {
          name = "nh-no-nu-completion";
          paths = [pkgs.nh];
          meta = pkgs.nh.meta;
          postBuild = ''
            rm -f $out/share/nushell/vendor/autoload/nh.nu
          '';
        };
      };
    };

    environment.systemPackages = with pkgs; [
      btop
      dua
      ripgrep
      fd
      undollar
      usbutils
      file
      tree
      unzip
    ];

    networking.hostName = "nixos"; # Define your hostname.
    networking.networkmanager.enable = true;

    time.timeZone = "Europe/Amsterdam";
    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "nl_NL.UTF-8";
      LC_IDENTIFICATION = "nl_NL.UTF-8";
      LC_MEASUREMENT = "nl_NL.UTF-8";
      LC_MONETARY = "nl_NL.UTF-8";
      LC_NAME = "nl_NL.UTF-8";
      LC_NUMERIC = "nl_NL.UTF-8";
      LC_PAPER = "nl_NL.UTF-8";
      LC_TELEPHONE = "nl_NL.UTF-8";
      LC_TIME = "nl_NL.UTF-8";
    };

    security.sudo.extraConfig = ''
      Defaults pwfeedback
    '';
  };
}
