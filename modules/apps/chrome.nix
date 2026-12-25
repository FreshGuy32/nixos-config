{ den, ... }:
{
  den.aspects.apps.chrome = {
    includes = [
      (den.batteries.unfree [
        "google-chrome"
      ])
    ];

    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          google-chrome
        ];
      };

    persistHome.directories = [
      ".config/google-chrome"
    ];
  };
}
