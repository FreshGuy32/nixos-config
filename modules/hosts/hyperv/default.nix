{ den, ... }: {
  den.aspects.hyperv = {
    includes = [
      (den.batteries.unfree [
        "nvidia-x11"
        "nvidia-settings"
      ])

      den.aspects.apps.dev.nh

      den.aspects.core.boot
      den.aspects.core.disk.zfs
      den.aspects.core.disk.zfs.rollback
      den.aspects.core.impermanence
      den.aspects.core.locale
      den.aspects.core.services

      den.aspects.core.users
    ];

    nixos = { ... }: {
      imports = [
        ./_hardware.nix
      ];
    };

    settings.disk.zfs.device = "/dev/sda";
  };
}
