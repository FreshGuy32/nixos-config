_: {
  den.aspects.apps.dev.boxes = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          gnome-boxes
        ];
      };

    persistHome.directories = [
      ".local/share/gnome-boxes" # VM disk images and Boxes state
      ".local/share/libvirt" # user-session libvirt data
      ".config/libvirt" # user-session libvirt VM definitions
    ];
  };
}
