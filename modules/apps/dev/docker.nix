{ lib, ... }:
{
  den.aspects.apps.dev.docker = {
    settings.nvidia = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable the NVIDIA container toolkit for GPU access in Docker containers";
    };

    nixos =
      { host, ... }:
      {
        virtualisation.docker = {
          enable = true;
          autoPrune = {
            enable = true;
            dates = "weekly";
          };
        };

        # GPU access in containers (docker run --device nvidia.com/gpu=all ...)
        hardware.nvidia-container-toolkit.enable = host.settings.apps.dev.docker.nvidia;
      };

    provides.to-users.user.extraGroups = [ "docker" ];

    persistHome.directories = [
      ".docker" # Docker config directory
    ];
  };
}