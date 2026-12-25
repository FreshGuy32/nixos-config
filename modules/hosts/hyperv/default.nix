{ den, ... }: {
  den.aspects.hyperv = {
    includes = [
      den.aspects.roles.core
      den.aspects.roles.dev
      den.aspects.roles.workstation

      den.aspects.desktop.gnome

      den.aspects.core.users
    ];

    nixos = { config, ... }: {
      imports = [
        ./_hardware.nix
      ];

      # The in-kernel nct6683 driver claims the same chip
      boot.blacklistedKernelModules = [
        "nct6683"
        "i8042.nopnp"
      ];

      virtualisation.hypervGuest.enable = true;

      boot.kernelParams = [
        "i8042.nopnp"
        "video=Virtual-1:1920x1080"
        "video=hyperv_fb:1920x1080"
      ];
    };

  };
  den.hosts.x86_64-linux.hyperv.settings.core.disk.zfs.device = "/dev/sda";
den.hosts.x86_64-linux.hyperv.settings.core.disk.zfs.swapSize = "4G";
}
