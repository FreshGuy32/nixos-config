{
  den.aspects.tower.nixos = { lib, ... }: {
    disko.devices.disk.main.imageSize = lib.mkDefault "20G";
    # disko.devices.disk.data0.imageSize = lib.mkDefault "4G";

    virtualisation.vmVariantWithDisko = {
      virtualisation.fileSystems."/persist".neededForBoot = true;
      virtualisation.memorySize = 4096;
      virtualisation.cores = 4;
    };
  };
}
