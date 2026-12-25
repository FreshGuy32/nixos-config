_: {
  den.aspects.apps.dev.git = {
    nixos.programs.git = {
      enable = true;
      config.safe.directory = [ "/etc/nixos" ];
    };

    provides.to-users.homeManager =
      { config, ... }:
      {
        programs.git = {
          enable = true;
          settings.credential.helper = "store --file=${config.xdg.dataHome}/git/credentials";
        };
      };

    persistHome.directories = [
      ".local/share/git" # credential store
    ];
  };
}
