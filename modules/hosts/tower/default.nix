{ den, ... }: {
  den.aspects.pc = {
    includes = [
      (den.batteries.unfree [
        "nvidia-x11"
        "nvidia-settings"
      ])

      den.aspects.apps.dev.docker
      den.aspects.apps.dev.nh
      den.aspects.apps.dev.ollama

      den.aspects.apps.gaming.steam
      den.aspects.apps.utility.coolercontrol

      den.aspects.core.boot
      den.aspects.core.locale
      den.aspects.core.services

      den.aspects.hardware.audio
      den.aspects.hardware.bluetooth
      den.aspects.hardware.graphics
      den.aspects.hardware.kernel

      den.aspects.core.impermanence
    ];

    nixos = { config, ... }: {
      imports = [
        ./_hardware.nix
      ];

      hardware.nvidia = {
        open = true;
        modesetting.enable = true;
        nvidiaSettings = true;

        package = config.boot.kernelPackages.nvidiaPackages.production;
      };
    };
  };
}
