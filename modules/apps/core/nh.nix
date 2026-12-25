_: {
  den.aspects.apps.core.nh = {
    provides.to-users.homeManager = _: {
      programs.nh = {
        enable = true;
        flake = "/etc/nixos";

        clean = {
          enable = true;
          extraArgs = "--keep 3 --keep-since 7d";
        };
      };
    };
  };
}
