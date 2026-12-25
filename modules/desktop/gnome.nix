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
        ];
        systemPackages = [
          pkgs.dconf-editor
          pkgs.gnome-tweaks
        ];
      };
    };

    persistHome = {
      directories = [
        ".config/dconf"
        ".local/share/flatpak/db"
        ".local/share/keyrings"
      ];
    };

    provides.to-users.homeManager = { pkgs, lib, ... }: {
      programs.gnome-shell = {
        enable = true;
        extensions = [
          { package = pkgs.gnomeExtensions.dash-to-dock; }
          { package = pkgs.gnomeExtensions.auto-accent-colour; }
          { package = pkgs.gnomeExtensions.accent-directories; }
          { package = pkgs.gnomeExtensions.dynamic-music-pill; }
        ];

        dconf = {
          settings = lib.mkDefault {
            "org/gnome/desktop/background" = {
              color-shading-type = "solid";
              picture-uri = "file:///home/mathias/nixos-config/assets/bg-image.jpg";
              picture-uri-dark = "file:///home/mathias/nixos-config/assets/bg-image.jpg";
            };
            "org/gnome/desktop/interface" = {
              color-scheme = "prefer-dark";
            };
            "org/gnome/desktop/session" = {
              idle-delay = 900;
            };
            "org/gnome/settings-daemon/plugins/power" = {
              sleep-inactive-ac-type = "suspend";
              sleep-inactive-ac-timeout = 3600;
            };
            "org/gnome/shell" = {
              favorite-apps = [
                "org.gnome.Nautilus.desktop"
                "google-chrome.desktop"
                "code.desktop"
                "spotify.desktop"
                "org.gnome.Console.desktop"
                "steam.desktop"
                "com.heroicgameslauncher.hgl.desktop"
              ];
              last-selected-power-profile = "performance";
            };

            "org/gnome/shell/extensions/dash-to-dock" = {
              show-mounts-network = true;
              apply-custom-theme = true;
            };

            "org/gnome/shell/extensions/dynamic-music-pill" = {
              pill-dynamic-width = true;
              scroll-action = "volume";
            };
          };
        };

        gtk = {
          enable = true;
          theme = {
            name = "Adwaita-dark";
            package = pkgs.gnome-themes-extra;
          };
          iconTheme = {
            name = "MoreWaita";
            package = pkgs.morewaita-icon-theme;
          };
          gtk4.theme = null;
        };

        qt = {
          enable = true;
          platformTheme.name = "Adwaita-dark";
          style = {
            name = "Adwaita-dark";
            package = pkgs.adwaita-qt;
          };
        };
      };
    };
  };
}
