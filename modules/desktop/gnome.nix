_: {
  den.aspects.desktop.gnome = {
    nixos = { pkgs, ... }: {
      programs.dconf.enable = true;

      environment = {
        gnome.excludePackages = [
          pkgs.gnome-tour
          pkgs.gedit
          pkgs.cheese
          pkgs.gnome-music
          pkgs.epiphany
          pkgs.geary
          pkgs.tali
          pkgs.iagno
          pkgs.hitori
          pkgs.atomix
          pkgs.yelp
          pkgs.gnome-contacts
          pkgs.gnome-initial-setup
          pkgs.orca
          pkgs.gnome-system-monitor
        ];
        systemPackages = [
          pkgs.dconf-editor
          pkgs.gnome-tweaks
        ];
      };
    };

    persistHome.directories = [
      ".config/dconf"
      ".local/share/flatpak/db"
      ".local/share/keyrings"
      ".var/app"
    ];

    persistHome.files = [
      ".config/monitors.xml"
    ];

    provides.to-users.homeManager = { pkgs, lib, ... }: {
      programs.gnome-shell = {
        enable = true;
        extensions = [
          { package = pkgs.gnomeExtensions.dash-to-dock; }
          { package = pkgs.gnomeExtensions.auto-accent-colour; }
          { package = pkgs.gnomeExtensions.accent-directories; }
        ];
      };

      dconf.settings = {
        "org/gnome/shell/extensions/dash-to-dock" = {
          show-mounts-network = lib.mkDefault true;
          apply-custom-theme = lib.mkDefault true;
        };
      };
    };
  };
}
