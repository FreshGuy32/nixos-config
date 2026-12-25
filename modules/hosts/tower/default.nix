{ den, ... }: {
  den.aspects.tower = {
    includes = [
      (den.batteries.unfree [
        "nvidia-x11"
        "nvidia-settings"
      ])

      den.aspects.roles.core
      den.aspects.roles.dev
      den.aspects.roles.gaming
      den.aspects.roles.workstation

      den.aspects.apps.dev.ollama

      den.aspects.apps.utility.solaar
      den.aspects.apps.utility.coolercontrol

      den.aspects.desktop.gnome
    ];

    nixos = { config, ... }: {
      imports = [
        ./_hardware.nix
      ];

      services.xserver.videoDrivers = [ "nvidia" ];

      hardware.nvidia = {
        open = true;
        modesetting.enable = true;
        nvidiaSettings = true;

        package = config.boot.kernelPackages.nvidiaPackages.production;
      };

      boot.extraModulePackages = [ config.boot.kernelPackages.nct6687d ];
      boot.kernelModules = [ "nct6687" ];
    };
  };

  den.hosts.x86_64-linux.tower.settings.apps.dev.docker.nvidia = true;
  den.hosts.x86_64-linux.tower.settings.apps.dev.ollama.loadModels = [
    "qwen4:35b-a3b"
  ];

  den.hosts.x86_64-linux.tower.settings.core.disk.zfs.device = "/dev/sdb";
  den.hosts.x86_64-linux.tower.settings.core.disk.zfs.swapSize = "16G";
}
