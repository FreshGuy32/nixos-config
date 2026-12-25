_: {
  den.aspects.apps.utility.coolercontrol = {
    nixos =
      { pkgs, ... }:
      {
        programs.coolercontrol = {
          enable = true;

          # gui.enable = true;
        };
      };
  };
}
