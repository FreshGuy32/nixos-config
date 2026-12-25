_: {
  den.aspects.apps.dev.docker = {
    nixos = {
      virtualisation.docker = {
        enable = true;
        autoPrune = {
          enable = true;
          dates = "weekly";
        };
      };

      # GPU access in containers (docker run --device nvidia.com/gpu=all ...)
      hardware.nvidia-container-toolkit.enable = true;
    };

    provides.to-users.user.extraGroups = [ "docker" ];

    persistHome = {
      directories = [
        ".docker" # Docker config directory
      ];
    };
  };
}
