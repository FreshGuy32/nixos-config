{
  lib,
  inputs,
  ...
}:
{
  den.aspects.core.disk.zfs = {
    settings.device = lib.mkOption {
      type = lib.types.str;
      description = "Device used for the ZFS pool";
      example = "/dev/disk/by-id/nvme-example";
    };

    nixos = { ... }: {
      imports = [
        inputs.disko.nixosModules.disko
        inputs.disko-zfs.nixosModules.default
      ];

      disko = {
        zfs.enable = true;
        devices = {
          disk.main = {
            type = "disk";
            device = "/dev/sda"; # host.settings.disk.zfs.device;
            content = {
              type = "gpt";
              partitions = {
                ESP = {
                  size = "1G";
                  type = "EF00";
                  content = {
                    type = "filesystem";
                    format = "vfat";
                    mountpoint = "/boot";
                    mountOptions = [ "umask=0077" ];
                  };
                };

                zfs = {
                  size = "100%";
                  content = {
                    type = "zfs";
                    pool = "zroot";
                  };
                };
              };
            };
          };
          zpool.zroot = {
            type = "zpool";
            options.ashift = "12";
            rootFsOptions = {
              acltype = "posixacl";
              atime = "off";
              compression = "zstd";
              mountpoint = "none";
              xattr = "sa";
            };
            datasets = {
              "local" = {
                type = "zfs_fs";
                options.mountpoint = "none";
              };
              "local/home" = {
                type = "zfs_fs";
                mountpoint = "/home";
                options."com.sun:auto-snapshot" = "true";
              };
              "local/nix" = {
                type = "zfs_fs";
                mountpoint = "/nix";
                options."com.sun:auto-snapshot" = "false";
              };
              "local/persist" = {
                type = "zfs_fs";
                mountpoint = "/persist";
                options."com.sun:auto-snapshot" = "false";
              };
              "local/root" = {
                type = "zfs_fs";
                mountpoint = "/";
                options."com.sun:auto-snapshot" = "false";
                postCreateHook = ''
                  zfs list -t snapshot -H -o name |
                    grep -E '^zroot/local/root@blank$' ||
                    zfs snapshot zroot/local/root@blank
                '';
              };
            };
          };
        };
      };
      fileSystems."/persist".neededForBoot = true;
    };
  };
}
