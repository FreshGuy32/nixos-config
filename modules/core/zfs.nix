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

    settings.swapSize = lib.mkOption {
      type = lib.types.str;
      default = "16G";
      description = "Size of the swap partition on the boot drive";
      example = "32G";
    };

    settings.additionalDevices = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Additional devices, each initialized with a single ZFS partition in the zdata pool";
      example = [
        "/dev/disk/by-id/ata-example-1"
        "/dev/disk/by-id/ata-example-2"
      ];
    };

    nixos =
      { host, ... }:
      let
        additionalDevices = host.settings.core.disk.zfs.additionalDevices;
        hasAdditionalDevices = additionalDevices != [ ];

        additionalDisks = lib.listToAttrs (
          lib.imap0 (
            i: device:
            lib.nameValuePair "data${toString i}" {
              type = "disk";
              inherit device;
              content = {
                type = "gpt";
                partitions.zfs = {
                  size = "100%";
                  content = {
                    type = "zfs";
                    pool = "zdata";
                  };
                };
              };
            }
          ) additionalDevices
        );
      in
      {
        imports = [
          inputs.disko.nixosModules.disko
          inputs.disko-zfs.nixosModules.default
        ];

        disko = {
          zfs.enable = true;
          devices = lib.mkMerge [
            {
              disk.main = {
                type = "disk";
                device = host.settings.core.disk.zfs.device;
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

                    swap = {
                      size = host.settings.core.disk.zfs.swapSize;
                      type = "8200";
                      content = {
                        type = "swap";
                        discardPolicy = "once";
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

                  "local/docker" = {
                    type = "zfs_fs";
                    mountpoint = "/var/lib/docker";
                    options."com.sun:auto-snapshot" = "false";
                  };

                  "local/ollama" = {
                    type = "zfs_fs";
                    mountpoint = "/var/lib/ollama";
                    options."com.sun:auto-snapshot" = "false";
                  };
                };
              };
            }

            { disk = additionalDisks; }

            (lib.mkIf hasAdditionalDevices {
              zpool.zdata = {
                type = "zpool";
                options.ashift = "12";
                rootFsOptions = {
                  acltype = "posixacl";
                  atime = "off";
                  compression = "zstd";
                  mountpoint = "none";
                  xattr = "sa";
                };
              };
            })
          ];
        };

        boot.zfs.extraPools = lib.optionals hasAdditionalDevices [ "zdata" ];

        fileSystems."/persist".neededForBoot = true;
      };
  };
}