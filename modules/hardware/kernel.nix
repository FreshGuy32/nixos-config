{ ... }:
{
  den.aspects.hardware.kernel = {
    nixos =
      { config, ... }:
      {
        boot.extraModulePackages = [ config.boot.kernelPackages.nct6687d ];
        boot.kernelModules = [ "nct6687" ];

        # The in-kernel nct6683 driver claims the same chip
        boot.blacklistedKernelModules = [ "nct6683" ];
      };
  };
}
