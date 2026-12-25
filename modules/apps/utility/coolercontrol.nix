_: {
  den.aspects.apps.utility.coolercontrol = {
    nixos = _: {
      programs.coolercontrol.enable = true;
    };

    persist.directories = [
      "/etc/coolercontrol"
      "/var/lib/coolercontrol"
    ];
  };
}
