_: {
  den.aspects.apps.dev.nh = {
    homeManager = _: {
      programs.nh = {
        enable = true;
        flake = "/home/mathias/nixos-config";

        clean = {
          enable = true;
          extraArgs = "--keep 3 --keep-since 7d";
        };
      };
    };
  };
}
