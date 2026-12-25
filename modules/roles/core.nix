{ den, ... }:
{
  den.aspects.roles.core.includes = with den.aspects; [
    apps.core.nh

    core.boot
    core.impermanence
    core.locale
    core.nix
    core.security
    core.services
    core.disk.zfs
    core.disk.zfs-rollback
    core.nixos-config
  ];
}
