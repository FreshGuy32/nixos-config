{ ... }:
{
  den.aspects.core.disk.zfs-rollback.nixos =
    { config, ... }:
    {
      boot.initrd.systemd.services.rollback-root = {
        description = "Rollback ZFS root to blank snapshot";

        wantedBy = [ "initrd.target" ];

        requires = [ "zfs-import-zroot.service" ];
        after = [ "zfs-import-zroot.service" ];
        before = [ "sysroot.mount" ];

        path = [ config.boot.zfs.package ];

        unitConfig.DefaultDependencies = "no";
        serviceConfig.Type = "oneshot";

        script = ''
          zfs rollback -r zroot/local/root@blank
        '';
      };
    };
}
