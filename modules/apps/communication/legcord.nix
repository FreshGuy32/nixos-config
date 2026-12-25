_: {
  den.aspects.apps.communication.legcord = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          legcord
        ];
      };

    persistHome.directories = [
      ".config/legcord"
    ];
  };
}
