_: {
  den.aspects.apps.communication.karare = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = [ pkgs.karere ];
      };

    persistHome.directories = [ ".local/share/karere" ];
  };
}
