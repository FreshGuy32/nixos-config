{ den, ... }:
{
  den.aspects.core.disk.zfs.rollback.nixos = { config, ... }: {
    boot.initrd.systemd = {
      services.rollback-root = {
        description = "Rollback ZFS root to blank snapshot";
        wantedBy = [ "initrd.target" ];
        requires = [ "zfs-import-zroot.service" ];
        after = [ "zfs-import-zroot.service" ];
        before = [ "sysroot.mount" ];
        unitConfig.DefaultDependencies = "no";
        serviceConfig.Type = "oneshot";
        script = ''
          ${config.boot.zfs.package}/sbin/zfs rollback -r zroot/local/root@blank
        '';
      };
    };
  };
}
