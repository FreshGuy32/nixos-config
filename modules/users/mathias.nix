{ den, ... }:
{
  # user aspect
  den.aspects.mathias = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
      (den.batteries.user-shell "fish")

      den.aspects.apps.chrome

      den.aspects.apps.communication.legcord
      den.aspects.apps.communication.karare
      den.aspects.apps.communication.signal
      den.aspects.apps.communication.thunderbird

      den.aspects.apps.media.spotify

      den.aspects.apps.utility.bash
      den.aspects.apps.utility.switcheroo

      # personal GNOME customization
      den.aspects.desktop.gnome-mathias
    ];

    user.hashedPassword = "$y$j9T$z4/8JnTCaIfXlvvIfKKYK1$KI8flri/NH9f92AdskLCLA0X3bUvNRe6/BdjyKHQJt/";

    homeManager = _: {
      programs.git = {
        settings.user = {
          name = "FreshGuy32";
          email = "mathias.trapl@gmail.com";
        };
      };
    };

    # user can provide NixOS configurations
    # to any host it is included on
    # provides.to-hosts.nixos = { pkgs, ... }: { };
  };
}
