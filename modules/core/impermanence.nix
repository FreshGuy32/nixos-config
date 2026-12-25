{ den, inputs, ... }:
{
  den.quirks.persist.description = "System paths preserved across reboots";
  den.quirks.persistHome.description = "Home paths preserved across reboots";

  den.aspects.core.impermanence = {
    persist.directories = [
      "/var/lib/nixos"
    ];

    nixos =
      { persist, lib, ... }:
      {
        imports = [
          inputs.impermanence.nixosModules.impermanence
        ];

        environment.persistence."/persist" = {
          directories = lib.unique (
            lib.concatMap (entry: entry.directories or [ ]) persist
          );

          files = lib.unique (
            lib.concatMap (entry: entry.files or [ ]) persist
          );
        };
      };

    homeManager =
      { persistHome, lib, ... }:
      {
        home.persistence."/persist" = {
          directories = lib.unique (
            lib.concatMap (entry: entry.directories or [ ]) persistHome
          );

          files = lib.unique (
            lib.concatMap (entry: entry.files or [ ]) persistHome
          );
        };
      };
  };
}
