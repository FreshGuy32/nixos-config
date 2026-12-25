{ den, ... }:
{
  den.aspects.apps.dev.vscode = {
    includes = [
      (den.batteries.unfree [
        "vscode"
        "vscode-extension-ms-dotnettools-csdevkit"
        "vscode-extension-ms-vscode-remote-remote-containers"
        "vscode-extension-ms-vscode-remote-remote-ssh"
        "vscode-extension-ms-vscode-remote-vscode-remote-extensionpack"
      ])
    ];

    persistHome = {
      directories = [
        ".config/Code"
        ".vscode"
      ];
    };

    homeManager =
      { pkgs, ... }:
      {
        programs.vscode = {
          enable = true;
          package = pkgs.vscode;
          mutableExtensionsDir = false;

          profiles.default = {
            enableExtensionUpdateCheck = false;
            enableUpdateCheck = false;

            userSettings = {
              "workbench.iconTheme" = "material-icon-theme";
              "window.titleBarStyle" = "custom";
              "git.autofetch" = true;
              "git.confirmSync" = false;
            };

            extensions = with pkgs.vscode-extensions; [
              pkief.material-icon-theme
              saoudrizwan.claude-dev
              ms-vscode-remote.remote-containers
            ];
          };
        };
      };
  };
}
