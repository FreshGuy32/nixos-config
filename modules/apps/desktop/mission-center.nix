_: {
  den.aspects.apps.desktop.mission-center = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.mission-center
        pkgs.nethogs
        pkgs.lm_sensors
      ];

      system.activationScripts.missionCenterBash = ''
        mkdir -p /bin
        ln -sfn ${pkgs.bash}/bin/bash /bin/bash
      '';
    };
  };
}
