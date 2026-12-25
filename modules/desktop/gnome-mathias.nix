# personal GNOME customization for mathias
_: {
  den.aspects.desktop.gnome-mathias = {
    homeManager =
      { pkgs, lib, ... }:
      let
        wallpaper = pkgs.stdenvNoCC.mkDerivation {
          pname = "gnome-mathias-wallpaper";
          version = "1";
          src = ../../assets/bg-image.jpg;
          dontUnpack = true;
          installPhase = "install -Dm644 $src $out/share/backgrounds/bg-image.jpg";
        };

        inherit (lib.hm.gvariant)
          mkDictionaryEntry
          mkVariant
          mkInt32
          ;

        appPosition =
          name: position:
          mkDictionaryEntry [
            name
            (mkVariant [
              (mkDictionaryEntry [
                "position"
                (mkVariant (mkInt32 position))
              ])
            ])
          ];

        appPage = apps: lib.imap0 (position: name: appPosition name position) apps;

        appPickerLayout = [
          (appPage [
            "org.gnome.Calculator.desktop"
            "org.gnome.Calendar.desktop"
            "org.gnome.Characters.desktop"
            "org.coolercontrol.CoolerControl.desktop"
            "cups.desktop"
            "org.gnome.Extensions.desktop"
            "legcord.desktop"
            "org.gnome.Maps.desktop"
            "nixos-manual.desktop"
            "nvidia-settings.desktop"
            "org.gnome.Settings.desktop"
            "org.gnome.SimpleScan.desktop"
            "signal.desktop"
            "org.gnome.Snapshot.desktop"
            "System"
            "org.gnome.TextEditor.desktop"
            "thunderbird.desktop"
            "Utilities"
            "org.gnome.Weather.desktop"
            "org.gnome.clocks.desktop"
            "xterm.desktop"
          ])
        ];
      in
      {
        programs.gnome-shell = {
          enable = true;
          extensions = [
            { package = pkgs.gnomeExtensions.dynamic-music-pill; }
          ];
        };

        dconf.settings = {
          "org/gnome/desktop/background" = {
            color-shading-type = "solid";
            picture-uri = "file://${wallpaper}/share/backgrounds/bg-image.jpg";
            picture-uri-dark = "file://${wallpaper}/share/backgrounds/bg-image.jpg";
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

          "org/gnome/desktop/app-folders" = {
            folder-children = [
              "System"
              "Utilities"
            ];
          };

          "org/gnome/desktop/app-folders/folders/System" = {
            apps = [
              "org.gnome.baobab.desktop"
              "org.gnome.DiskUtility.desktop"
              "org.gnome.Logs.desktop"
              "io.missioncenter.MissionCenter.desktop"
              "org.gnome.tweaks.desktop"
            ];

            name = "X-GNOME-Shell-System.directory";
            translate = true;
          };

          "org/gnome/desktop/app-folders/folders/Utilities" = {
            apps = [
              "org.gnome.Connections.desktop"
              "io.gitlab.adhami3310.Converter.desktop"
              "org.gnome.Decibels.desktop"
              "ca.desrt.dconf-editor.desktop"
              "org.gnome.font-viewer.desktop"
              "org.gnome.Loupe.desktop"
              "org.gnome.Papers.desktop"
              "org.gnome.seahorse.Application.desktop"
              "org.gnome.Showtime.desktop"
            ];

            name = "X-GNOME-Shell-Utilities.directory";
            translate = true;
          };

          "org/gnome/shell" = {
            app-picker-layout = appPickerLayout;

            disable-user-extensions = false;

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
            welcome-dialog-last-shown-version = "51.1";
          };

          "org/gnome/shell/extensions/dash-to-dock" = {
            apply-custom-theme = true;
            show-mounts-network = true;
          };

          "org/gnome/shell/extensions/dynamic-music-pill" = {
            enable-blur-pill = false;
            pill-dynamic-width = true;
            scroll-action = "volume";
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
}
