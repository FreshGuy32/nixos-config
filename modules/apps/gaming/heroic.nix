_: {
  den.aspects.apps.gaming.heroic = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          heroic
        ];
      };

    persistHome.directories = [
      ".config/heroic"
      ".local/share/heroic"
    ];
  };
}
